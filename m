From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.java: add frontear as maintainer
Date: Sat, 24 Jan 2026 00:19:46 +0000
Message-ID: <483222.patch.f50a625ff4b7@nixpkgs.nixlore.dev>
In-Reply-To: <483222@nixpkgs.nixlore.dev>
References: <483222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483222/commits/f50a625ff4b742a9a4860cd46b5fa2234344e617
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ed366e2dda11..b85a73158395 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3994,7 +3994,7 @@ let
           homepage = "https://github.com/redhat-developer/vscode-java";
           changelog = "https://marketplace.visualstudio.com/items/redhat.java/changelog";
           license = lib.licenses.epl20;
-          maintainers = [ ];
+          maintainers = [ lib.maintainers.frontear ];
           broken = lib.versionOlder jdk.version "17";
         };
       };
