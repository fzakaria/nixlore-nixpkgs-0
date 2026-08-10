From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nototools: 0.3.2 -> 0.4.1
Date: Mon, 10 Aug 2026 11:51:54 +0000
Message-ID: <551106.patch.0679060a614a@nixpkgs.nixlore.dev>
In-Reply-To: <551106@nixpkgs.nixlore.dev>
References: <551106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551106/commits/0679060a614a5902c547164c2ec4e3ccfb54b2d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nototools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nototools/package.nix b/pkgs/by-name/no/nototools/package.nix
index c9ee49c93b4b..172a6a52c5a2 100644
--- a/pkgs/by-name/no/nototools/package.nix
+++ b/pkgs/by-name/no/nototools/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nototools";
-  version = "0.3.2";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "nototools";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-0se0YcnhDwwMbt2C4hep0T/JEidHfFRUnm2Sy7qr2uk=";
+    sha256 = "sha256-QQVAaBUO5rGTctDssKx77X6xuw8Jvkstr3sYnvIsXgM=";
   };
 
   build-system = with python3Packages; [
