From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponysay: fix version scheme
Date: Sat, 25 Jul 2026 23:44:59 +0000
Message-ID: <545791.patch.9146541e5319@nixpkgs.nixlore.dev>
In-Reply-To: <545791@nixpkgs.nixlore.dev>
References: <545791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545791/commits/9146541e5319833ae23c614e0fcfc35c81641023
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/ponysay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/ponysay/package.nix b/pkgs/by-name/po/ponysay/package.nix
index 8a821b71dd8f..0fa1c09cc9fb 100644
--- a/pkgs/by-name/po/ponysay/package.nix
+++ b/pkgs/by-name/po/ponysay/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ponysay";
-  version = "unstable-2021-03-27";
+  version = "3.0.3-unstable-2021-03-27";
 
   src = fetchFromGitHub {
     owner = "erkin";
