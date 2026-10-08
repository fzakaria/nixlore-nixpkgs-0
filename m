From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/48] hister: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:24 +0000
Message-ID: <571819.patch.83152fcf86fc@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/83152fcf86fc84b4ef60a92673adf1b47b11ca14
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hister/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
index fab11dc219a9..91e5e8d0d841 100644
--- a/pkgs/by-name/hi/hister/package.nix
+++ b/pkgs/by-name/hi/hister/package.nix
@@ -24,7 +24,6 @@ buildGoModule (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   vendorHash = "sha256-piPns+kq6ZCM4Bpe7nzdjHjkZKe1VV6UY9IIMshNGpo=";
   proxyVendor = true;
