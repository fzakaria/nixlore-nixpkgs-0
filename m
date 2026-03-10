From: "Korrat" <me@korr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava-portfolio-returns: Fix dependency hash for NPM deps
Date: Tue, 10 Mar 2026 16:56:45 +0000
Message-ID: <498586.patch.335d1cefebe8@nixpkgs.nixlore.dev>
In-Reply-To: <498586@nixpkgs.nixlore.dev>
References: <498586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498586/commits/335d1cefebe8b4978e4005315dd3bfe7e412563a
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava-portfolio-returns/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
index ec38ca5fe303..eee3e24713dd 100644
--- a/pkgs/development/python-modules/fava-portfolio-returns/default.nix
+++ b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
@@ -28,7 +28,7 @@ let
 
     src = "${src}/frontend";
 
-    npmDepsHash = "sha256-MDoZC5IAR9puWMLBhLb5HRoagBPyNiyJ+0879ljCNUo=";
+    npmDepsHash = "sha256-/9sCyhGUOZ/muwJNKABy7ouPJa5ieVXjIFCSWw9AyRo=";
 
     postPatch = ''
       substituteInPlace package.json \
