From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.quart-schema: fix homepage
Date: Sat, 08 Aug 2026 10:42:39 +0000
Message-ID: <550453.patch.43f0c9ad93f5@nixpkgs.nixlore.dev>
In-Reply-To: <550453@nixpkgs.nixlore.dev>
References: <550453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550453/commits/43f0c9ad93f540c8224065cf48c3adb389077080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart-schema/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
index 683865328bef..110fa6806119 100644
--- a/pkgs/development/python-modules/quart-schema/default.nix
+++ b/pkgs/development/python-modules/quart-schema/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Create subcommand-based CLI programs with docopt";
-    homepage = "https://github.com/abingham/docopt-subcommands";
+    homepage = "https://github.com/pgjones/quart-schema";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
