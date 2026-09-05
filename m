From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] steampipePackages.steampipe-plugin-azure: fix license
Date: Sat, 05 Sep 2026 00:16:43 +0000
Message-ID: <560052.patch.c613e437e270@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/c613e437e270ecb7122b614dc97ea4b5fd3e49eb
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/steampipe-packages/steampipe-plugin-azure/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
index 8c86373628e2..14b7e56affca 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
@@ -43,7 +43,7 @@ buildGoModule rec {
     changelog = "https://github.com/turbot/steampipe-plugin-azure/blob/v${version}/CHANGELOG.md";
     description = "Azure Plugin for Steampipe";
     homepage = "https://github.com/turbot/steampipe-plugin-azure";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     longDescription = "Use SQL to instantly query Azure resources across regions and subscriptions.";
     maintainers = [ ];
     platforms = steampipe.meta.platforms;
