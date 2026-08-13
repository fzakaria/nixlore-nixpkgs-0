From: "TrueWulf" <283985092+TrueWulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wolfetch: enable structured attrs
Date: Thu, 13 Aug 2026 20:17:36 +0000
Message-ID: <552407.patch.df35a2893733@nixpkgs.nixlore.dev>
In-Reply-To: <552407@nixpkgs.nixlore.dev>
References: <552407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552407/commits/df35a2893733e4dbff5c61ac680ab107fc8b0154
X-GitHub-Login: truewulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfetch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wolfetch/package.nix b/pkgs/by-name/wo/wolfetch/package.nix
index c7acd65bb60c..9e99d052b588 100644
--- a/pkgs/by-name/wo/wolfetch/package.nix
+++ b/pkgs/by-name/wo/wolfetch/package.nix
@@ -5,6 +5,7 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
   pname = "wolfetch";
   version = "0.5.4";
 
