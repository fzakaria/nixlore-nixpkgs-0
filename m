From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmiutil: 3.2.1 -> 3.2.2
Date: Fri, 13 Feb 2026 00:47:41 +0000
Message-ID: <489968.patch.6ebebf2594e6@nixpkgs.nixlore.dev>
In-Reply-To: <489968@nixpkgs.nixlore.dev>
References: <489968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489968/commits/6ebebf2594e60da3ab29b333c5fbcbd6d557d4cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmiutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipmiutil/package.nix b/pkgs/by-name/ip/ipmiutil/package.nix
index 0755bd10415a..3368b1b58e66 100644
--- a/pkgs/by-name/ip/ipmiutil/package.nix
+++ b/pkgs/by-name/ip/ipmiutil/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipmiutil";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/ipmiutil/ipmiutil-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-BIEbLmV/+YzTHkS5GnAMnzPEyd2To2yPyYfeH0fCQCQ=";
+    sha256 = "sha256-N/m8jmsYwRVeTV6jjIe4OQi3rMekT7xeOvST8m74t2c=";
   };
 
   buildInputs = [ openssl ];
