From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwhoisd: 0.2.0 -> 0.2.1
Date: Fri, 04 Dec 2026 04:56:07 +0000
Message-ID: <597336.patch.94290f0fe0ce@nixpkgs.nixlore.dev>
In-Reply-To: <597336@nixpkgs.nixlore.dev>
References: <597336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597336/commits/94290f0fe0ce9a6c13c2434922731a8da9ceb8d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwhoisd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uw/uwhoisd/package.nix b/pkgs/by-name/uw/uwhoisd/package.nix
index 2e30488d385e..9edfdea5d62a 100644
--- a/pkgs/by-name/uw/uwhoisd/package.nix
+++ b/pkgs/by-name/uw/uwhoisd/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "uwhoisd";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kgaughan";
     repo = "uwhoisd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fYcuwypxG1woupKcttiYBjf5FWAziQWXMaSGFLdlOKM=";
+    hash = "sha256-t1Cm1Bt3o29NjVfERv5R7zFTsFuMA8LcsNjkfx73xpM=";
   };
 
   build-system = with python3.pkgs; [
