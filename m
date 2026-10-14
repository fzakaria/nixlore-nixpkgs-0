From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 5.6 -> 5.7
Date: Wed, 14 Oct 2026 01:08:48 +0000
Message-ID: <573840.patch.a731cac1c9a9@nixpkgs.nixlore.dev>
In-Reply-To: <573840@nixpkgs.nixlore.dev>
References: <573840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573840/commits/a731cac1c9a994fc56cf74e1bcd99f940a6c48c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypnotix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index d93c7ece8d2f..46768d9fb0e9 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypnotix";
-  version = "5.6";
+  version = "5.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = finalAttrs.version;
-    hash = "sha256-7CPrRMoVM1FaU8aJlnZigTkHa97bDPdwcu4JY7sERJQ=";
+    hash = "sha256-I0L2gZMofPM93JLZyU9Mn0WHNw8RNhncIfe2IE26Vxw=";
   };
 
   patches = [
