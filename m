From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmowgli: 2.1.3-unstable-2024-04-01 -> 2.1.3-unstable-2026-08-12
Date: Wed, 19 Aug 2026 10:43:45 +0000
Message-ID: <554246.patch.e7e5e9727157@nixpkgs.nixlore.dev>
In-Reply-To: <554246@nixpkgs.nixlore.dev>
References: <554246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554246/commits/e7e5e9727157afdce8d4e3a7990f8c3ac97c80c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmowgli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmowgli/package.nix b/pkgs/by-name/li/libmowgli/package.nix
index 91904bdfd343..2c4d2215352f 100644
--- a/pkgs/by-name/li/libmowgli/package.nix
+++ b/pkgs/by-name/li/libmowgli/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmowgli";
-  version = "2.1.3-unstable-2024-04-01";
+  version = "2.1.3-unstable-2026-08-12";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "libmowgli-2";
-    rev = "878f7e931b55d36e2e1b27807f7a620cbb0577d8";
-    hash = "sha256-Ik0GDsC0vEFNW/s10u+kNubqVh95ZqXb2I5W9iyU1z4=";
+    rev = "35d10d758d5aec35c9265640969e5d1dd32f975b";
+    hash = "sha256-6jGGUhwFN9zb+oAuVBzW6GbeNn3iaNm3QxfTsUvBM2w=";
   };
 
   passthru.updateScript = nix-update-script {
