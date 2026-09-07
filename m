From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rad-key: 0.2.0 -> 0.2.1
Date: Mon, 07 Sep 2026 16:55:08 +0000
Message-ID: <560950.patch.cefb51ff73cc@nixpkgs.nixlore.dev>
In-Reply-To: <560950@nixpkgs.nixlore.dev>
References: <560950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560950/commits/cefb51ff73ccc9d0e26e23b9e47ba501ed94c4ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rad-key/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
index bd61d293bed6..1fe9511a1f11 100644
--- a/pkgs/by-name/ra/rad-key/package.nix
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -12,7 +12,7 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rad-key";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     seed = "radicle.defelo.de";
     repo = "zFF3JpT1VrrsDYogDPtVZMHw6P4x";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-l0PJo8unFWgBu+0NofjjryWsQx3RcT0oPHe/j2YEZW0=";
+    hash = "sha256-zQMfxEAWDP+4kNObtrf7dJCLrLeJB48Lv6g+bTF8d68=";
   };
 
   nativeBuildInputs = [ zig ];
