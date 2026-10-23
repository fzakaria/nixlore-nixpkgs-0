From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvfs: 0.1.0-unstable-2026-09-09 -> 0-unstable-2026-10-21
Date: Fri, 23 Oct 2026 12:45:50 +0000
Message-ID: <577837.patch.e28c33c7f7e3@nixpkgs.nixlore.dev>
In-Reply-To: <577837@nixpkgs.nixlore.dev>
References: <577837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577837/commits/e28c33c7f7e3182f4c8722b623eaf11940096d55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
index 11f8d96855fd..db4dabceb0eb 100644
--- a/pkgs/by-name/op/openvfs/package.nix
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -12,7 +12,7 @@
 #
 stdenv.mkDerivation {
   pname = "openvfs";
-  version = "0.1.0-unstable-2026-09-09";
+  version = "0-unstable-2026-10-21";
 
   outputs = [
     "out"
@@ -23,8 +23,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "openvfs";
-    rev = "56fc0514d09875f0ab8c754d8242318ab47e584f";
-    hash = "sha256-NeIuatnvTCHakZU1JhwuX4euXevXNglmEdrH0QaYqYg=";
+    rev = "c20c0fe4925607cb835a2d98f29632e954c558dd";
+    hash = "sha256-e2r+L1jUV/iSVuVbf9bvgSCiyxbuUvNej+ynZre8+dM=";
   };
 
   __structuredAttrs = true;
