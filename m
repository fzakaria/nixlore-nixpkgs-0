From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-mono: 0.320 -> 1.000
Date: Fri, 09 Oct 2026 17:19:39 +0000
Message-ID: <572192.patch.1e1c9964e536@nixpkgs.nixlore.dev>
In-Reply-To: <572192@nixpkgs.nixlore.dev>
References: <572192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572192/commits/1e1c9964e536475ddc365c34fb24baf303a2292f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paper-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paper-mono/package.nix b/pkgs/by-name/pa/paper-mono/package.nix
index ad519e0cca81..c4221b106219 100644
--- a/pkgs/by-name/pa/paper-mono/package.nix
+++ b/pkgs/by-name/pa/paper-mono/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "paper-mono";
-  version = "0.320";
+  version = "1.000";
   __structuredAttrs = true;
 
   outputs = [
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/paper-design/paper-mono/releases/download/v${finalAttrs.version}/paper-mono-v${finalAttrs.version}.zip";
-    hash = "sha256-IF5CxmXgkf9xNjOID3BgBInRAOoyOrpPa0FhrkSAqe8=";
+    hash = "sha256-h5yTJS+Oln2r4HcuHu3gjrw41udw/Uj/rmV/niPfaEg=";
   };
 
   strictDeps = true;
