From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asunder: 3.0.1 -> 3.0.2
Date: Sat, 07 Feb 2026 12:39:32 +0000
Message-ID: <487945.patch.ba52c96059a0@nixpkgs.nixlore.dev>
In-Reply-To: <487945@nixpkgs.nixlore.dev>
References: <487945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487945/commits/ba52c96059a084b9aa6622016c010f3f52ac4004
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asunder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asunder/package.nix b/pkgs/by-name/as/asunder/package.nix
index 40c6d1009dd7..0dade5ac7bcf 100644
--- a/pkgs/by-name/as/asunder/package.nix
+++ b/pkgs/by-name/as/asunder/package.nix
@@ -36,11 +36,11 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.0.1";
+  version = "3.0.2";
   pname = "asunder";
   src = fetchurl {
     url = "http://littlesvr.ca/asunder/releases/asunder-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-iGji4bl7ZofIAOf2EiYqMWu4V+3TmIN2jOYottJTN2s=";
+    hash = "sha256-txNB10bM9WqnexeFxq+BqmQdCErD00t4vrU3YYhItks=";
   };
 
   nativeBuildInputs = [
