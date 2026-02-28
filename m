From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kaidan: 0.15.0 -> 0.16.0
Date: Sat, 28 Feb 2026 06:52:23 +0000
Message-ID: <495112.patch.85f412b37d7d@nixpkgs.nixlore.dev>
In-Reply-To: <495112@nixpkgs.nixlore.dev>
References: <495112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495112/commits/85f412b37d7d06dc62858aaf29131442f2d08068
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index 291b1b540e52..640ccd540e1d 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lnckK1EXHsXs0+CX25bo8mGIK36lSgIWqixPfvwQzQM=";
+    hash = "sha256-24Gls5FNOPOFg0uXidqe/FnLxraOGfT5OX6FbfdhtuQ=";
   };
 
   nativeBuildInputs = [
