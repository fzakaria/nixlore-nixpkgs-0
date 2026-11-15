From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] filezilla: 3.71.1 -> 3.72.1
Date: Sun, 15 Nov 2026 14:38:00 +0000
Message-ID: <588614.patch.ce6b53462be7@nixpkgs.nixlore.dev>
In-Reply-To: <588614@nixpkgs.nixlore.dev>
References: <588614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588614/commits/ce6b53462be73b197db2268fd87ebb7a0aaaa04c
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filezilla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 78fd568f8420..f3d9d3db1502 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "filezilla";
-  version = "3.71.1";
+  version = "3.72.1";
   __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
     # See https://trac.filezilla-project.org/ticket/13186
     url = "https://sources.archlinux.org/other/filezilla/filezilla-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Pfm5s+Wyw33G2ey4g1VKuhQKAuxHw9a1IzO/FzOvTaQ=";
+    hash = "sha256-5xFqeuj20+TJ4zegsEKYS3xbV/ypImZqw9j8r7qBd2Q=";
   };
 
   # The engine library uses pugixml but doesn't link it, which only works
