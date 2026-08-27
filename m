From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_chuffed:_0.13.2_=E2=86=92_0.14.0?=
Date: Thu, 27 Aug 2026 20:41:26 +0000
Message-ID: <557161.patch.351315da2e5e@nixpkgs.nixlore.dev>
In-Reply-To: <557161@nixpkgs.nixlore.dev>
References: <557161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557161/commits/351315da2e5e131e02e5288676dc9f7eb3bd4b42
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuffed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chuffed/package.nix b/pkgs/by-name/ch/chuffed/package.nix
index bfa411a1e8fd..49005c89b34c 100644
--- a/pkgs/by-name/ch/chuffed/package.nix
+++ b/pkgs/by-name/ch/chuffed/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "chuffed";
-  version = "0.13.2";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "chuffed";
     repo = "chuffed";
     tag = finalAttrs.version;
-    hash = "sha256-D4HEcCDcJi05AL9suc7Twtf/wjpwBkLEeumGY3nNi5g=";
+    hash = "sha256-4IVv1O3NM/C/34aBsBz19qT+pkIUMkkoQ1XtwDzLqFA=";
   };
 
   nativeBuildInputs = [ cmake ];
