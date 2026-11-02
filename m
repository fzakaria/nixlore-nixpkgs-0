From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara: 4.5.7 -> 4.6.0
Date: Mon, 02 Nov 2026 23:57:44 +0000
Message-ID: <582475.patch.8fd6a6cbe349@nixpkgs.nixlore.dev>
In-Reply-To: <582475@nixpkgs.nixlore.dev>
References: <582475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582475/commits/8fd6a6cbe3493c8511840303c2ff8f4cd828236e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index 6a78cef1c4e4..1e0707078514 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yara";
-  version = "4.5.7";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4PK/GU02mcgMSkFllqGZ7zmswQb8b6bkfEWLoCGHo3E=";
+    hash = "sha256-EMeJdk3w05EunzHzK+pDitB9YUgTNZKKuJi8cSjdBgs=";
   };
 
   nativeBuildInputs = [
