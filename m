From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghdl: 6.0.0 -> 6.1.0
Date: Sun, 29 Nov 2026 03:39:07 +0000
Message-ID: <594868.patch.8b94c8c65b7d@nixpkgs.nixlore.dev>
In-Reply-To: <594868@nixpkgs.nixlore.dev>
References: <594868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594868/commits/8b94c8c65b7d5ec2da73bc621ef93f93cee826ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 482c740e99758fd30c39b437c5ce5e2ee87a4a8b)
---
 pkgs/by-name/gh/ghdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
index 3f843bafb4da..a4964d11e697 100644
--- a/pkgs/by-name/gh/ghdl/package.nix
+++ b/pkgs/by-name/gh/ghdl/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ghdl-${backend}";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "ghdl";
     repo = "ghdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q5lAWMa1SFjoIJTdWlHSbS4Cg5RYWiej8F05Xrz9ArY=";
+    hash = "sha256-B9uh9offcL/EIDdXok597DtomO1HemvoazA7KRDIheg=";
   };
 
   strictDeps = true;
