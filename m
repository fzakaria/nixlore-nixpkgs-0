From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 0-unstable-2026-01-20 -> 0-unstable-2026-02-09
Date: Wed, 28 Jan 2026 01:35:32 +0000
Message-ID: <484603.patch.ffcf2329d26f@nixpkgs.nixlore.dev>
In-Reply-To: <484603@nixpkgs.nixlore.dev>
References: <484603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484603/commits/ffcf2329d26fa01890e0b91fa30b10fce72203b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 0368fc0fbd8b..ac7d3d50adc3 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -19,14 +19,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "0-unstable-2026-01-20";
+  version = "0-unstable-2026-02-09";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "9997de2f62d1875644f02ddf96cf485a4baecb6f";
-    hash = "sha256-i25tkhqjsfo0YKz8To/+gzazW1v4f8qUGqJQ8OLrkqE=";
+    rev = "6c4fdbe1ad198fac36c320fd45c5957324a80b8e";
+    hash = "sha256-mg5WZMIPGsFu9MxSrUcuJUPMbfMsF77el5yb/7rc10k=";
   };
 
   nativeBuildInputs = [
