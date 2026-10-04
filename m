From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.visualstudiotoolsforunity.vstuc: drop maintainership
Date: Sun, 04 Oct 2026 20:43:36 +0000
Message-ID: <570276.patch.ca6044bbf5e2@nixpkgs.nixlore.dev>
In-Reply-To: <570276@nixpkgs.nixlore.dev>
References: <570276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570276/commits/ca6044bbf5e2417aa3972d5cb2d41260f8201094
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 24aa4b465506..7cbfa9ed7132 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5133,7 +5133,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=visualstudiotoolsforunity.vstuc";
           homepage = "https://github.com/MicrosoftDocs/vscode-dotnettools";
           license = lib.licenses.unfree;
-          maintainers = [ lib.maintainers.mib ];
+          maintainers = [ ];
         };
       };
 
