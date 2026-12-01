From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faudio: 26.11 -> 26.12
Date: Tue, 01 Dec 2026 23:26:31 +0000
Message-ID: <596334.patch.f4b93a890fb3@nixpkgs.nixlore.dev>
In-Reply-To: <596334@nixpkgs.nixlore.dev>
References: <596334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596334/commits/f4b93a890fb3843ce66285b3ffe055214c45e12c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faudio/package.nix b/pkgs/by-name/fa/faudio/package.nix
index db94e54caa43..ef2dad4bda5b 100644
--- a/pkgs/by-name/fa/faudio/package.nix
+++ b/pkgs/by-name/fa/faudio/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faudio";
-  version = "26.11";
+  version = "26.12";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FAudio";
     tag = finalAttrs.version;
-    hash = "sha256-EpS6f3WXrbOdBZRLgNN3CgpItdtmFaW+TIlY8Et5/vY=";
+    hash = "sha256-7BqKaTu9q/jQx6yCAbTbmu3L6ySoTt7vBjPAfutOBFU=";
   };
 
   nativeBuildInputs = [ cmake ];
