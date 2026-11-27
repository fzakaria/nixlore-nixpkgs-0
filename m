From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: 2.15.3 -> 2.15.4
Date: Fri, 27 Nov 2026 09:10:56 +0000
Message-ID: <594030.patch.5adb503f82fe@nixpkgs.nixlore.dev>
In-Reply-To: <594030@nixpkgs.nixlore.dev>
References: <594030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594030/commits/5adb503f82fe9c71b125aa29fa6699f920b4cc04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2f0fba321f0fc1d32a21e8d6790b038fa9f7194)
---
 pkgs/by-name/sn/snowflake/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index fd4b3163b610..bda1d1a39c64 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "snowflake";
-  version = "2.15.3";
+  version = "2.15.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vQ/NyMnrvjMqTJ1888e34yD9ctnhVM0bZCu3ZMSvVVk=";
+    hash = "sha256-5Q3zqNCpjaT4m+WKDhvNnhkEQEHHDsveA+RuIh6tvrI=";
   };
 
-  vendorHash = "sha256-vC9lq4zZaRkLoxFAEPo7vE+zY8hWknPAUX1zgv8cAmE=";
+  vendorHash = "sha256-vjkXoYV1MsdggTySNy7qHIu467sZmFH9aA48fBCqg60=";
 
   meta = {
     description = "System to defeat internet censorship";
