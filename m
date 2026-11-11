From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: 8.3.4191.30 -> 8.3.4191.35
Date: Wed, 11 Nov 2026 08:58:37 +0000
Message-ID: <586624.patch.61f44d4823f9@nixpkgs.nixlore.dev>
In-Reply-To: <586624@nixpkgs.nixlore.dev>
References: <586624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586624/commits/61f44d4823f9e90209e0a72b1145ff6266ac1a49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79968a198ca62f9ea191fb932657adef57654c2f)
---
 pkgs/by-name/vi/vivaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 5500e4da707c..69f1942183b1 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -66,7 +66,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "8.3.4191.30";
+  version = "8.3.4191.35";
 
   suffix =
     {
@@ -79,8 +79,8 @@ stdenv.mkDerivation rec {
     url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
-        aarch64-linux = "sha256-h0O6ju12DcMYff0YU2gKcZy95KazEnqmOHd0rGrmiSo=";
-        x86_64-linux = "sha256-9lfwg4RH0RV4T/QGX5FR8BDwgtYkweLhJsSFNVllf4s=";
+        aarch64-linux = "sha256-8+PTbBjWIpe7mZ7xrtxQf3DnuZ+BblQ0MeYI3aKs3hY=";
+        x86_64-linux = "sha256-RS1Rabhp01smGGAFcPqasGNhDIebNdR87p4LIE9P+ng=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
