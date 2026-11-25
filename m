From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorrent-rasterbar-2_1_x: 2.1.2 -> 2.1.3
Date: Wed, 25 Nov 2026 01:09:12 +0000
Message-ID: <592767.patch.cbcdad2917a6@nixpkgs.nixlore.dev>
In-Reply-To: <592767@nixpkgs.nixlore.dev>
References: <592767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592767/commits/cbcdad2917a604900fd5e804082889c55f0b6fba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab5afd3fca7f8f17678cd41e5e9dff8148b4b773)
---
 pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
index f9d1f359af60..a32b49e3ae11 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
@@ -18,14 +18,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rasterbar";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-z2G4T+eJQjFspOIyOo8pz+CgNYJT2MByegoSjok/FeM=";
+    hash = "sha256-SVtE8VKXxQLUWCSz0m+AihwgcLx05Ebo6mpKTchu8sU=";
   };
 
   nativeBuildInputs = [
