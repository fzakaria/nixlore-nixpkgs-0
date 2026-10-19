From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nco: 5.4.0 -> 5.4.2
Date: Mon, 19 Oct 2026 06:01:35 +0000
Message-ID: <575853.patch.e3c0029ead7c@nixpkgs.nixlore.dev>
In-Reply-To: <575853@nixpkgs.nixlore.dev>
References: <575853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575853/commits/e3c0029ead7c9b16a5247ec0397f8a0dca2b44a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/nco/package.nix b/pkgs/by-name/nc/nco/package.nix
index f882bb2bebc9..9b157a39e35b 100644
--- a/pkgs/by-name/nc/nco/package.nix
+++ b/pkgs/by-name/nc/nco/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nco";
-  version = "5.4.0";
+  version = "5.4.2";
 
   src = fetchFromGitHub {
     owner = "nco";
     repo = "nco";
     tag = finalAttrs.version;
-    hash = "sha256-5yavmrv3j+a1SuuQ16jJ/Z5E0enOr8+jEFi30vEO/LI=";
+    hash = "sha256-Kvso9zI8eNimh0FRDnQK8L1T8Kpi3Twk8vn659KBUME=";
   };
 
   nativeBuildInputs = [
