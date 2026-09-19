From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuspell: 5.1.8 -> 5.1.9
Date: Sat, 19 Sep 2026 21:00:14 +0000
Message-ID: <565045.patch.e3ae6d9c6a5d@nixpkgs.nixlore.dev>
In-Reply-To: <565045@nixpkgs.nixlore.dev>
References: <565045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565045/commits/e3ae6d9c6a5db804371ac0940ef1ad0459f57855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nuspell/nuspell/blob/v5.1.9/CHANGELOG.md
---
 pkgs/by-name/nu/nuspell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
index 2afe483a4429..04c3ddd2a2b1 100644
--- a/pkgs/by-name/nu/nuspell/package.nix
+++ b/pkgs/by-name/nu/nuspell/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nuspell";
-  version = "5.1.8";
+  version = "5.1.9";
 
   src = fetchFromGitHub {
     owner = "nuspell";
     repo = "nuspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-foMq1Gx30/EmYIHMPXTeraV3XcwBBVGnjMRjGE9+Xbw=";
+    hash = "sha256-39lj/44rnMWDzCVLY1LMuutCVL7Y0+7CSl7zydUF1cU=";
   };
 
   nativeBuildInputs = [
