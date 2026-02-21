From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-02-14 -> 0-unstable-2026-02-21
Date: Sat, 21 Feb 2026 12:29:59 +0000
Message-ID: <492751.patch.4f853ef39932@nixpkgs.nixlore.dev>
In-Reply-To: <492751@nixpkgs.nixlore.dev>
References: <492751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492751/commits/4f853ef39932458609d899278208e7fe7107c4d1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anomalyco/models.dev/compare/5a008354709f3331f1070cb2c70c184ac8845996..c36b8e94339b004bddc0d84f816bcac14babe1ba
---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 811f5ab8b997..e552b2beebd7 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-02-14";
+  version = "0-unstable-2026-02-21";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "5a008354709f3331f1070cb2c70c184ac8845996";
-    hash = "sha256-XMblZXkqrtZSHa0d96sbPtcMQCJfnHZdnQEpaZqc0O0=";
+    rev = "c36b8e94339b004bddc0d84f816bcac14babe1ba";
+    hash = "sha256-z8yswVNWuf/aDbwirp99nCw4VCfzCVIOB4+5s5CKo3I=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
