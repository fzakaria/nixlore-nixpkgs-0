From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depot-cli: fix darwin build
Date: Wed, 09 Sep 2026 20:32:13 +0000
Message-ID: <561720.patch.23a98b0bdba0@nixpkgs.nixlore.dev>
In-Reply-To: <561720@nixpkgs.nixlore.dev>
References: <561720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561720/commits/23a98b0bdba012f09fcaa26953eaed6ebe72844e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/depot-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/depot-cli/package.nix b/pkgs/by-name/de/depot-cli/package.nix
index 7b23bb76adde..da4935cb3df7 100644
--- a/pkgs/by-name/de/depot-cli/package.nix
+++ b/pkgs/by-name/de/depot-cli/package.nix
@@ -13,6 +13,7 @@ buildGoModule (finalAttrs: {
   version = "2.101.73";
 
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "depot";
