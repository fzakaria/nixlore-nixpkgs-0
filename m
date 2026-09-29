From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] avahi: enable strictDeps and __structuredAttrs
Date: Tue, 29 Sep 2026 03:07:40 +0000
Message-ID: <568093.patch.a73df21840ab@nixpkgs.nixlore.dev>
In-Reply-To: <568093@nixpkgs.nixlore.dev>
References: <568093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568093/commits/a73df21840abb524c804e5058669a0625b67bd9a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb42dc25bb3b22c59df2cafb6504249ceecd00de)
---
 pkgs/by-name/av/avahi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index e8c1423e853d..9391869da180 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -188,6 +188,9 @@ stdenv.mkDerivation rec {
     rm common/acx_pthread.m4
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [
     pkg-config
   ];
