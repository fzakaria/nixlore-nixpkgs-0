From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotemplate: 3.12.0 -> 3.12.1
Date: Wed, 21 Oct 2026 20:47:12 +0000
Message-ID: <577004.patch.008f1d0cc878@nixpkgs.nixlore.dev>
In-Reply-To: <577004@nixpkgs.nixlore.dev>
References: <577004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577004/commits/008f1d0cc878a5d1e31765240924daeae793bed2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotemplate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotemplate/package.nix b/pkgs/by-name/go/gotemplate/package.nix
index 99f71a72ef27..d5e3f89a19fb 100644
--- a/pkgs/by-name/go/gotemplate/package.nix
+++ b/pkgs/by-name/go/gotemplate/package.nix
@@ -6,16 +6,16 @@
 buildGoModule (finalAttrs: {
 
   pname = "gotemplate";
-  version = "3.12.0";
+  version = "3.12.1";
 
   src = fetchFromGitHub {
     owner = "coveooss";
     repo = "gotemplate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XcSlQ0Gw+EW2sJK+M2Sp9pcSSy2wsdRZ3MeFewhx7nw=";
+    hash = "sha256-O3tImosacomIQGAnbShCOWjwuvwo3HsXViVBSHj6Z6c=";
   };
 
-  vendorHash = "sha256-iNH0YmmZ/Qlc7WDoIbORd+uVg0rbQVKL6hX7YvbL0BE=";
+  vendorHash = "sha256-gxKtwA9i9wYWYsBx7zSfKiTsADN8cC7tbWzoX2mctZM=";
 
   # This is the value reported when running `gotemplate --version`,
   # see https://github.com/coveooss/gotemplate/issues/262
