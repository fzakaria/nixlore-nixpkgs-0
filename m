From: "Sean Link" <nixpkgsemail.undecided494@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailer: 16.11 -> 17.2
Date: Tue, 28 Jul 2026 16:07:16 +0000
Message-ID: <546743.patch.8e9d67d313c3@nixpkgs.nixlore.dev>
In-Reply-To: <546743@nixpkgs.nixlore.dev>
References: <546743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546743/commits/8e9d67d313c369059917515426ddec9e4d6fffd4
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jailer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
index c7eb887026b9..07d2318ac70d 100644
--- a/pkgs/by-name/ja/jailer/package.nix
+++ b/pkgs/by-name/ja/jailer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jailer";
-  version = "16.11";
+  version = "17.2";
 
   src = fetchFromGitHub {
     owner = "Wisser";
     repo = "Jailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bSwLxO7UtKv82WoF/OcFROtbLfkdeupLtoR2/ELzO1U=";
+    hash = "sha256-5vNa+jV3a0bkTPw1gCaVvB3VCVmhmeMKIORaAKcbo3g=";
   };
 
   nativeBuildInputs = [
