From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdread: 7.0.1 -> 7.1.1
Date: Thu, 23 Jul 2026 04:07:28 +0000
Message-ID: <544760.patch.4d5066c88c7a@nixpkgs.nixlore.dev>
In-Reply-To: <544760@nixpkgs.nixlore.dev>
References: <544760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544760/commits/4d5066c88c7a4b31f6ae9656195724c902634f0f
X-GitHub-Login: r-ryantm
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
