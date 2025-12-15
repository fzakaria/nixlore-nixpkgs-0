From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textadept: 12.8 -> 12.9
Date: Mon, 15 Dec 2025 20:18:31 +0000
Message-ID: <471137.patch.f0090ebf5fd9@nixpkgs.nixlore.dev>
In-Reply-To: <471137@nixpkgs.nixlore.dev>
References: <471137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471137/commits/f0090ebf5fd99e95b9ebda394a290d1f5862721a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textadept/deps.nix    | 12 ++++++------
 pkgs/by-name/te/textadept/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/textadept/deps.nix b/pkgs/by-name/te/textadept/deps.nix
index feec82e52dfe..15ce6c7c7662 100644
--- a/pkgs/by-name/te/textadept/deps.nix
+++ b/pkgs/by-name/te/textadept/deps.nix
@@ -10,9 +10,9 @@
     sha256 = "sha256-G/CEzNVkwJl8CIFmSjtVEOX1bDqnnnO9hJR3VjLQf3k=";
   };
   # scintillua
-  "scintillua_6.5.zip" = {
-    url = "https://github.com/orbitalquark/scintillua/archive/scintillua_6.5.zip";
-    sha256 = "sha256-mXE4wcEenEf7vgUNyPBPzwu5vSiupbDub656+jlLP68=";
+  "scintillua_6.6.zip" = {
+    url = "https://github.com/orbitalquark/scintillua/archive/scintillua_6.6.zip";
+    sha256 = "sha256-rFza9/ISeet3GsEi9mCM6mUl9mptBfOKWbxMyYKQvGA=";
   };
   # lua
   "lua-5.4.8.tar.gz" = {
@@ -50,8 +50,8 @@
     sha256 = "sha256-IbFow4rbIvS0g5HYGT28OSfx8uZ4wgWNaUSim2Ssxsk=";
   };
   # singleapp
-  "v3.4.0.zip" = {
-    url = "https://github.com/itay-grudev/SingleApplication/archive/refs/tags/v3.4.0.zip";
-    sha256 = "sha256-FwyzM+R9ALpGH9u2RXab4Sqi4Q+p3Qs+8EdfhjPGcXY=";
+  "v3.5.3.zip" = {
+    url = "https://github.com/itay-grudev/SingleApplication/archive/refs/tags/v3.5.3.zip";
+    sha256 = "sha256-7Ipook2pdDl2aDcKWp0f4oG/y9c5DtGxRkKSFjTxiB8=";
   };
 }
diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index 18f4fb1a6bf7..ef71798e3ab8 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -10,14 +10,14 @@
   ncurses,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "12.8";
+  version = "12.9";
   pname = "textadept";
 
   src = fetchFromGitHub {
     owner = "orbitalquark";
     repo = "textadept";
     tag = "textadept_${finalAttrs.version}";
-    hash = "sha256-ba5YSZaWGGEFFAbHNNXv2/a4dWrG/o5mTySCmlPauWs=";
+    hash = "sha256-vpBmDcnaHdpYZIfcy482G4NGor+64Dh1tzryb8JJ+c8=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
