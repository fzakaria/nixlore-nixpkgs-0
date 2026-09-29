From: "Yaniv Sharon" <yanooni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: 3.9.8.60034 -> 3.9.11.60043
Date: Tue, 29 Sep 2026 19:21:58 +0000
Message-ID: <568356.patch.80bfecb7946b@nixpkgs.nixlore.dev>
In-Reply-To: <568356@nixpkgs.nixlore.dev>
References: <568356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568356/commits/80bfecb7946b94e970711d6fcc3a8045b22a33f9
X-GitHub-Login: YSYanivSharon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index 0812aafe0514..ac2f109b5a0c 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -18,8 +18,8 @@
 let
   pname = "insync";
   # Find a binary from https://www.insynchq.com/downloads/linux
-  version = "3.9.8.60034";
-  web-archive-id = "20260301163242"; # upload via https://web.archive.org/save/
+  version = "3.9.11.60043";
+  web-archive-id = "20260929183129"; # upload via https://web.archive.org/save/
   debian-dist = "forky_amd64";
   insync-pkg = stdenvNoCC.mkDerivation {
     pname = "${pname}-pkg";
@@ -30,7 +30,7 @@ let
         "https://cdn.insynchq.com/builds/linux/${version}/insync_${version}-${debian-dist}.deb"
         "https://web.archive.org/web/${web-archive-id}/${builtins.elemAt urls 0}"
       ];
-      hash = "sha256-EeTp49so038/bEJ9P1ubPiSj7dKhGHtHmkV0ExMCmj0=";
+      hash = "sha256-FaNsdye/EjZUBsZZr2bLfkQ+OgyfQ53UEgR+YSeBczs=";
     };
 
     nativeBuildInputs = [
