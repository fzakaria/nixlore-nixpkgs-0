From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpptest: 2.0.0 -> 2.0.1
Date: Mon, 28 Sep 2026 00:39:46 +0000
Message-ID: <567707.patch.839bbb92fbba@nixpkgs.nixlore.dev>
In-Reply-To: <567707@nixpkgs.nixlore.dev>
References: <567707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567707/commits/839bbb92fbba36a045e412fd91315dd6c43e39e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpptest/package.nix b/pkgs/by-name/cp/cpptest/package.nix
index 8ca514ceded9..99ea8706cb14 100644
--- a/pkgs/by-name/cp/cpptest/package.nix
+++ b/pkgs/by-name/cp/cpptest/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpptest";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/cpptest/cpptest/cpptest-${finalAttrs.version}/cpptest-${finalAttrs.version}.tar.gz";
-    sha256 = "0lpy3f2fjx1srh02myanlp6zfi497whlldcrnij39ghfhm0arcnm";
+    sha256 = "sha256-bKrKAU/QBl74KAkw9kWbfjXapxq6t+wgnP0aLzCd9oM=";
   };
 
   meta = {
