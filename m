From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: 2.15.2 -> 2.15.3
Date: Sat, 14 Nov 2026 19:35:49 +0000
Message-ID: <588313.patch.8da232ab6f61@nixpkgs.nixlore.dev>
In-Reply-To: <588313@nixpkgs.nixlore.dev>
References: <588313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588313/commits/8da232ab6f61d05ed9ce8868321e98e9d4a07da5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index ea637e0ef127..fd4b3163b610 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "snowflake";
-  version = "2.15.2";
+  version = "2.15.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sjJ/72Rhyr1ITiGuJhPzVzzBuRWlJ2JZhiNHgFW0PLs=";
+    hash = "sha256-vQ/NyMnrvjMqTJ1888e34yD9ctnhVM0bZCu3ZMSvVVk=";
   };
 
   vendorHash = "sha256-vC9lq4zZaRkLoxFAEPo7vE+zY8hWknPAUX1zgv8cAmE=";
