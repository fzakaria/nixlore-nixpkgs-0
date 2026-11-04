From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-container: 0.17 -> 1.0.1
Date: Wed, 04 Nov 2026 07:31:30 +0000
Message-ID: <583029.patch.a87e54484f76@nixpkgs.nixlore.dev>
In-Reply-To: <583029@nixpkgs.nixlore.dev>
References: <583029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583029/commits/a87e54484f76cc155fb9877375894a4bd87e8031
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extra-container/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index 528149ff527c..b23246d8d7f4 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "extra-container";
-  version = "0.17";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "extra-container";
     repo = "extra-container";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fLE3qALPTc9audJ/r1IXMd8eva4mpTYyKW50iJJcDxA=";
+    hash = "sha256-uzuNW98yVwhG7fFpM0n9kRj38MGb4lgxz70QBcpdQh0=";
   };
 
   buildCommand = ''
