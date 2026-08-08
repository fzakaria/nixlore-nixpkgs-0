From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.quart-scheme: add meta.changelog
Date: Sat, 08 Aug 2026 10:42:40 +0000
Message-ID: <550453.patch.fae7237f1e96@nixpkgs.nixlore.dev>
In-Reply-To: <550453@nixpkgs.nixlore.dev>
References: <550453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550453/commits/fae7237f1e96540bf984c8681fd864bc479a11b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart-schema/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
index 110fa6806119..0c852ca28681 100644
--- a/pkgs/development/python-modules/quart-schema/default.nix
+++ b/pkgs/development/python-modules/quart-schema/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Create subcommand-based CLI programs with docopt";
     homepage = "https://github.com/pgjones/quart-schema";
+    changelog = "https://github.com/pgjones/quart-schema/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
