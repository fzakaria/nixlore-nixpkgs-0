From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dayon: 19.0.1 -> 19.0.2
Date: Tue, 01 Dec 2026 00:43:17 +0000
Message-ID: <595885.patch.1cefa7203f1d@nixpkgs.nixlore.dev>
In-Reply-To: <595885@nixpkgs.nixlore.dev>
References: <595885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595885/commits/1cefa7203f1d3d0a7b45ef5b23628f3bac833d02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dayon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dayon/package.nix b/pkgs/by-name/da/dayon/package.nix
index 3fc79fa0c7fe..dfcfaa43f3a9 100644
--- a/pkgs/by-name/da/dayon/package.nix
+++ b/pkgs/by-name/da/dayon/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dayon";
-  version = "19.0.1";
+  version = "19.0.2";
 
   src = fetchFromGitHub {
     owner = "RetGal";
     repo = "dayon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pEaf6sKr2no9+XiGSPM0cYzWvmHKrJQS+dXRJYqnPVs=";
+    hash = "sha256-wYSED50txxpND4ue8CRotOBHpcnkuulMIgqAw5i7CPQ=";
   };
 
   nativeBuildInputs = [
