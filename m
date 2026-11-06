From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_libdvdread:_7.0.1_=E2=86=92_7.1.1?=
Date: Fri, 06 Nov 2026 17:26:53 +0000
Message-ID: <584098.patch.6ba2e2d03167@nixpkgs.nixlore.dev>
In-Reply-To: <584098@nixpkgs.nixlore.dev>
References: <584098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584098/commits/6ba2e2d03167aab92c51deadcfac91b3b00fcec6
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdread/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdvdread/package.nix b/pkgs/by-name/li/libdvdread/package.nix
index 0dd1fc1f66d6..13eec434728a 100644
--- a/pkgs/by-name/li/libdvdread/package.nix
+++ b/pkgs/by-name/li/libdvdread/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdread";
-  version = "7.0.1";
+  version = "7.1.1";
 
   src = fetchurl {
     url = "https://get.videolan.org/libdvdread/${finalAttrs.version}/libdvdread-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";
+    hash = "sha256-oNR4dlSL7IBndLv42/ILsZuhOUZDgxVrMuuOWZFbkKk=";
   };
 
   nativeBuildInputs = [
