From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxsession: 0.5.6 -> 0.5.7
Date: Mon, 21 Sep 2026 01:12:47 +0000
Message-ID: <565386.patch.2cf4b22f40b7@nixpkgs.nixlore.dev>
In-Reply-To: <565386@nixpkgs.nixlore.dev>
References: <565386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565386/commits/2cf4b22f40b7dd586318b61cc21387e41198fb40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxsession/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
index d23101981afe..2495111eec15 100644
--- a/pkgs/by-name/lx/lxsession/package.nix
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxsession";
-  version = "0.5.6";
+  version = "0.5.7";
 
   src = fetchFromGitHub {
     owner = "lxde";
     repo = "lxsession";
     tag = finalAttrs.version;
-    hash = "sha256-3RnRF4oMCtZbIraHVqEPnkviAkELq7uYqyHY0uCf/lU=";
+    hash = "sha256-7dtQ6DgJxLO2T1Ioh/onMMkhvtt/JmaBIWEVSjuJTf8=";
   };
 
   nativeBuildInputs = [
