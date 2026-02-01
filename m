From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spleen: 2.1.0 -> 2.2.0
Date: Sun, 01 Feb 2026 13:15:50 +0000
Message-ID: <485930.patch.fdd4d5e66656@nixpkgs.nixlore.dev>
In-Reply-To: <485930@nixpkgs.nixlore.dev>
References: <485930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485930/commits/fdd4d5e666568eed57a595bbb2059f8c1ad6ccdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spleen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spleen/package.nix b/pkgs/by-name/sp/spleen/package.nix
index 51a925edc585..94ce3c0a035d 100644
--- a/pkgs/by-name/sp/spleen/package.nix
+++ b/pkgs/by-name/sp/spleen/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "spleen";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "https://github.com/fcambus/spleen/releases/download/${version}/spleen-${version}.tar.gz";
-    hash = "sha256-i0fFbxpuuFj7z540UwVXQEsC+7NFXjjmT7hEc/0MNy8=";
+    hash = "sha256-7EKSXGtW0hOMhisvlxR8hy5HL2dL8DQjQX2CegjWmok=";
   };
 
   nativeBuildInputs = [ mkfontscale ];
