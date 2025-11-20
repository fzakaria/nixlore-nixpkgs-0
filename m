From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] exifprobe: unstable-2018-06-19 -> 2.0.1-unstable-2018-06-19
Date: Thu, 20 Nov 2025 20:51:04 +0000
Message-ID: <463552.patch.77f42e1d96d0@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/77f42e1d96d0fa36cf45f644fb8572341a130ebc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exifprobe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exifprobe/package.nix b/pkgs/by-name/ex/exifprobe/package.nix
index 9e4ba63a1175..ed4e2737f102 100644
--- a/pkgs/by-name/ex/exifprobe/package.nix
+++ b/pkgs/by-name/ex/exifprobe/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "exifprobe";
-  version = "unstable-2018-06-19";
+  version = "2.0.1-unstable-2018-06-19";
 
   src = fetchFromGitHub {
     owner = "hfiguiere";
