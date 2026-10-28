From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-i18n: 2.6.1 -> 2.7.0
Date: Wed, 28 Oct 2026 01:34:39 +0000
Message-ID: <579885.patch.0741f4dbf15b@nixpkgs.nixlore.dev>
In-Reply-To: <579885@nixpkgs.nixlore.dev>
References: <579885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579885/commits/0741f4dbf15b01c6b1f93b6051aace9044b07192
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-i18n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-i18n/package.nix b/pkgs/by-name/go/go-i18n/package.nix
index cb5c3edb7ba8..8d4065b0eb55 100644
--- a/pkgs/by-name/go/go-i18n/package.nix
+++ b/pkgs/by-name/go/go-i18n/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "go-i18n";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "nicksnyder";
     repo = "go-i18n";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ag/8GBAwqkOyIVrdlaFYLxy9dgPOq7VbactrLmzxK7E=";
+    hash = "sha256-IOswveIccIu7AQWdnPjSlyDlE8W24dMa8AAKbVN1W1k=";
   };
 
-  vendorHash = "sha256-HhSzcK5FdOL2itnO/9kPTExbq0ZvVbvkl+aFtbv//4c=";
+  vendorHash = "sha256-Dyktd6BWk6nGmc9WArMYNi3/tN6Z2+zvCxZ8Gsd9SwM=";
 
   subPackages = [
     "goi18n"
