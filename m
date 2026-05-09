From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puppet: remove empty changelog
Date: Sat, 09 May 2026 05:12:55 +0000
Message-ID: <518271.patch.ce587ccb9f49@nixpkgs.nixlore.dev>
In-Reply-To: <518271@nixpkgs.nixlore.dev>
References: <518271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518271/commits/ce587ccb9f49c4afe785d854acc67178f92554f0
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

puppet never actually published a changelog, this removes the link to a
404.
---
 pkgs/by-name/pu/puppet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pu/puppet/package.nix b/pkgs/by-name/pu/puppet/package.nix
index 37d5afc1bc6c..ecffefd5d439 100644
--- a/pkgs/by-name/pu/puppet/package.nix
+++ b/pkgs/by-name/pu/puppet/package.nix
@@ -24,7 +24,6 @@
   meta = {
     description = "Server automation framework and application";
     homepage = "https://github.com/puppetlabs/puppet";
-    changelog = "https://github.com/puppetlabs/puppet/blob/main/CHANGELOG.md";
     license = lib.licenses.asl20;
     mainProgram = "puppet";
     maintainers = with lib.maintainers; [ baloo ];
