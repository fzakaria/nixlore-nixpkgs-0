From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snagboot: 2.4 -> 3.0.1
Date: Thu, 10 Sep 2026 00:02:48 +0000
Message-ID: <561767.patch.20a77be37129@nixpkgs.nixlore.dev>
In-Reply-To: <561767@nixpkgs.nixlore.dev>
References: <561767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561767/commits/20a77be37129bc0147cd39b0f2caa33158fc53af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snagboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index 19b935f1787e..05d2309fb8f7 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snagboot";
-  version = "2.4";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
+    hash = "sha256-0xAd7damKXx/dpf47u1YFoyp1sJzhLfAjdlExGjXn+c=";
   };
 
   build-system = with python3Packages; [
