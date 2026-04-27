From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkdocs-awesome-nav: fix changelog URL
Date: Mon, 27 Apr 2026 19:25:58 +0000
Message-ID: <514154.patch.c2a9e67c3dd0@nixpkgs.nixlore.dev>
In-Reply-To: <514154@nixpkgs.nixlore.dev>
References: <514154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514154/commits/c2a9e67c3dd0d9f41969f74ee665b52a086dc172
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-awesome-nav/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
index 9745d865e24a..035de58d6efb 100644
--- a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
+++ b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     description = "Plugin for customizing the navigation structure of your MkDocs site";
     homepage = "https://github.com/lukasgeiter/mkdocs-awesome-nav";
-    changelog = "https://github.com/lukasgeiter/mkdocs-awesome-nav/blob/${src.tag}/CHANGELOG";
+    changelog = "https://github.com/lukasgeiter/mkdocs-awesome-nav/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ phaer ];
   };
