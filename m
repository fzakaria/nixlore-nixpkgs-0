From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shopware-cli: set __darwinAllowLocalNetworking
Date: Thu, 04 Sep 2025 09:42:21 +0000
Message-ID: <440103.patch.9df2b1f22870@nixpkgs.nixlore.dev>
In-Reply-To: <440103@nixpkgs.nixlore.dev>
References: <440103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440103/commits/9df2b1f22870627e2fae4ab947a31b9111c4f5db
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shopware-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shopware-cli/package.nix b/pkgs/by-name/sh/shopware-cli/package.nix
index b1fd41338b38..0efbe10caeda 100644
--- a/pkgs/by-name/sh/shopware-cli/package.nix
+++ b/pkgs/by-name/sh/shopware-cli/package.nix
@@ -47,6 +47,8 @@ buildGoModule rec {
     "-X 'github.com/FriendsOfShopware/shopware-cli/cmd.version=${version}'"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Command line tool for Shopware 6";
     mainProgram = "shopware-cli";
