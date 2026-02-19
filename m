From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/50] python3Packages.oslo-log: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:25 +0000
Message-ID: <492257.patch.7e6283ff6e28@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/7e6283ff6e28982bc3dfdf900616c90a2e0cbc98
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-log/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index c72df54a7976..c221fb175b4c 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   # Manually set version because prb wants to get it from the git upstream repository (and we are
   # installing from tarball instead)
-  PBR_VERSION = version;
+  env.PBR_VERSION = version;
 
   build-system = [ setuptools ];
 
