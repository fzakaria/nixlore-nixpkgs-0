From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qbittorrent: 5.3.0 -> 5.3.1
Date: Sun, 06 Dec 2026 00:44:10 +0000
Message-ID: <598145.patch.7a9eca8dedbf@nixpkgs.nixlore.dev>
In-Reply-To: <598145@nixpkgs.nixlore.dev>
References: <598145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598145/commits/7a9eca8dedbff30dd32d3ac1de878f3f8a15bea8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be8b28d3034e1e70a3336df6966dea0920e8c0d2)
---
 pkgs/by-name/qb/qbittorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index 69453cf070d2..a34478e25eb2 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
-  version = "5.3.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "qbittorrent";
     repo = "qBittorrent";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-kJNl7AaH+vy57vFuofvEgW4fo5JbU9wwQJZJglmUkZA=";
+    hash = "sha256-43NoIGRffMymytIKMy1xnd4KY7vPf0BjmnTSXwBPtuY=";
   };
 
   nativeBuildInputs = [
