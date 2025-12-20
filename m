From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manga-cli: unstable-2022-04-11 -> unstable-2022-02-08
Date: Sat, 20 Dec 2025 18:57:56 +0000
Message-ID: <472789.patch.06286a98e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <472789@nixpkgs.nixlore.dev>
References: <472789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472789/commits/06286a98e4c3c4960ba68609aed2f791b97722a1
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/manga-cli/package.nix b/pkgs/by-name/ma/manga-cli/package.nix
index 3f0365b1df88..cb57e52d327b 100644
--- a/pkgs/by-name/ma/manga-cli/package.nix
+++ b/pkgs/by-name/ma/manga-cli/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "manga-cli";
-  version = "unstable-2022-04-11";
+  version = "unstable-2022-02-08";
 
   src = fetchFromGitHub {
-    owner = "7USTIN";
+    owner = "stl3";
     repo = "manga-cli";
-    rev = "a69fe935341eaf96618a6b2064d4dcb36c8690b5";
-    sha256 = "sha256-AnpOEgOBt2a9jtPNvfBnETGtc5Q1WBmSRFDvQB7uBE4=";
+    rev = "75c061f4a3b4fd76c289348fb04a4b4894eb251c";
+    sha256 = "sha256-o3C84w9MhE16YHzbFzzlozhirqNS2RhBHRCRyWoxU3w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
