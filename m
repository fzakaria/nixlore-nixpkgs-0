From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-mcp-server: add myself as maintainer
Date: Mon, 11 Aug 2025 19:56:48 +0000
Message-ID: <432912.patch.7993d3c24796@nixpkgs.nixlore.dev>
In-Reply-To: <432912@nixpkgs.nixlore.dev>
References: <432912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432912/commits/7993d3c24796d63fa53c5656580dc3db2966a6ae
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-mcp-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
index 90378399ce2b..7c79a7eecdf9 100644
--- a/pkgs/by-name/te/terraform-mcp-server/package.nix
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -43,7 +43,10 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/hashicorp/terraform-mcp-server";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ connerohnesorge ];
+    maintainers = with lib.maintainers; [
+      connerohnesorge
+      pilz
+    ];
     mainProgram = "terraform-mcp-server";
   };
 })
