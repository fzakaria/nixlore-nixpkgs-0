From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-k8s-go: 0.6.0 -> 0.6.7
Date: Sat, 21 Nov 2026 20:55:33 +0000
Message-ID: <591470.patch.2e904bb7e10a@nixpkgs.nixlore.dev>
In-Reply-To: <591470@nixpkgs.nixlore.dev>
References: <591470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591470/commits/2e904bb7e10a3356f6f34771a8d3475bed0c86f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-k8s-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
index 7b1096d835c5..7c4dba3b1e18 100644
--- a/pkgs/by-name/mc/mcp-k8s-go/package.nix
+++ b/pkgs/by-name/mc/mcp-k8s-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-k8s-go";
-  version = "0.6.0";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "strowk";
     repo = "mcp-k8s-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/5tmKngZTp5n8jDZwKAaG4ad+MPRFEJfgV/A5TMVLlM=";
+    hash = "sha256-BvFpQy87WcilxgIf+KUMaTl7HhCBgdbI7s/PYzxsRY0=";
   };
 
-  vendorHash = "sha256-WULy61Ntra9Jz4fhSVOzftzWyQxvPFyBfjuKlKTORqI=";
+  vendorHash = "sha256-kMQGjNaHMaW1KNiCMY8iI3J7BSfwPgF80AYTZKtqJAg=";
 
   doCheck = false;
 
