From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-02-21 -> 0-unstable-2026-03-01
Date: Sun, 01 Mar 2026 22:01:02 +0000
Message-ID: <495626.patch.9cf4d12b3052@nixpkgs.nixlore.dev>
In-Reply-To: <495626@nixpkgs.nixlore.dev>
References: <495626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495626/commits/9cf4d12b3052283abf83ffb35b1e01a76562dce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index e552b2beebd7..d48542b57eed 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-02-21";
+  version = "0-unstable-2026-03-01";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "c36b8e94339b004bddc0d84f816bcac14babe1ba";
-    hash = "sha256-z8yswVNWuf/aDbwirp99nCw4VCfzCVIOB4+5s5CKo3I=";
+    rev = "fec48b83d3ef80134f2636202bbb81774ecf631a";
+    hash = "sha256-nxUVyGzFwO7slGZr6lSHYqJKtEzYpW+eLxfMtAV28fk=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
