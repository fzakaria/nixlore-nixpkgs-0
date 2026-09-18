From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] kirocrew: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:52 +0000
Message-ID: <564651.patch.b92bf6f6df0d@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/b92bf6f6df0d3a5756bc0caef1e71eb1d727f62d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirocrew/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
index 12851b56602c..1bfc1860786d 100644
--- a/pkgs/by-name/ki/kirocrew/package.nix
+++ b/pkgs/by-name/ki/kirocrew/package.nix
@@ -103,7 +103,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     export HOME=$(mktemp -d)
   '';
   versionCheckKeepEnvironment = [ "HOME" ];
-  __structuredAttrs = true;
 
   passthru = {
     frontend = callPackage ./frontend.nix { kirocrew = finalAttrs.finalPackage; };
