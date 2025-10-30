From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bolt-launcher: 0.20.1 -> 0.20.2
Date: Thu, 30 Oct 2025 14:51:01 +0000
Message-ID: <457008.patch.be8715dd4b68@nixpkgs.nixlore.dev>
In-Reply-To: <457008@nixpkgs.nixlore.dev>
References: <457008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457008/commits/be8715dd4b68c0732cf3509485dad80b9b746633
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 7a02faf7701b..5f3752338424 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -40,14 +40,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.20.1";
+    version = "0.20.2";
 
     src = fetchFromGitHub {
       owner = "AdamCake";
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-SGrs6KFm1aHoKUxJ76HEN0dLSbA6+hJuJqVPA7vSSPc=";
+      hash = "sha256-FuBxZaTKGgaCqCiBEP5d0T44V7PQ4BNWJnckucqv+Cw=";
     };
 
     nativeBuildInputs = [
