From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] bind: 9.20.12 -> 9.20.13
Date: Fri, 24 Oct 2025 11:00:26 +0000
Message-ID: <455195.patch.8ce06a95adbe@nixpkgs.nixlore.dev>
In-Reply-To: <455195@nixpkgs.nixlore.dev>
References: <455195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455195/commits/8ce06a95adbe81a2334bbcf17459b62fc1d7727a
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://bind9.readthedocs.io/en/v9.20.13/changelog.html
(cherry picked from commit 6bbf8d1d95c08f7bcab3b6d41f45df5e3281db91)
---
 pkgs/by-name/bi/bind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index 36e65c5f7f53..594e0702e648 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bind";
-  version = "9.20.12";
+  version = "9.20.13";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${finalAttrs.version}/bind-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3TLW62dQTopDCq9wtO+JTz0CJrRMfgI3DJsNN38ceZk=";
+    hash = "sha256-FR+TdurTF+ZGpdDJ8BwGA4bYkRGNdDen+Cm7lyfHs0w=";
   };
 
   outputs = [
