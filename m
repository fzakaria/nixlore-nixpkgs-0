From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-i18n: 2.6.0 -> 2.6.1
Date: Thu, 01 Jan 2026 07:19:07 +0000
Message-ID: <475810.patch.b797ff8cf7ff@nixpkgs.nixlore.dev>
In-Reply-To: <475810@nixpkgs.nixlore.dev>
References: <475810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475810/commits/b797ff8cf7ff61345427d9fb4c39a068c62c441d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-i18n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-i18n/package.nix b/pkgs/by-name/go/go-i18n/package.nix
index d1e42129ed00..cb5c3edb7ba8 100644
--- a/pkgs/by-name/go/go-i18n/package.nix
+++ b/pkgs/by-name/go/go-i18n/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "go-i18n";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "nicksnyder";
     repo = "go-i18n";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UrSECFbpCIg5avJ+f3LkJy/ncZFHa4q8sDqDIQ3YZJM=";
+    hash = "sha256-ag/8GBAwqkOyIVrdlaFYLxy9dgPOq7VbactrLmzxK7E=";
   };
 
-  vendorHash = "sha256-4Kbdj2D6eJTjZtdsFMNES3AEZ0PEi01HS73uFNZsFMA=";
+  vendorHash = "sha256-HhSzcK5FdOL2itnO/9kPTExbq0ZvVbvkl+aFtbv//4c=";
 
   subPackages = [
     "goi18n"
