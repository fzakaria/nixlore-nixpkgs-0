From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergerfs: 2.41.1 -> 2.42.0
Date: Wed, 10 Jun 2026 22:15:46 +0000
Message-ID: <530527.patch.13b4ac09e298@nixpkgs.nixlore.dev>
In-Reply-To: <530527@nixpkgs.nixlore.dev>
References: <530527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530527/commits/13b4ac09e298203f8d2caefc39fd2513f5c9a88e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mergerfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mergerfs/package.nix b/pkgs/by-name/me/mergerfs/package.nix
index 401b07b2a49c..8cfc716e6f5c 100644
--- a/pkgs/by-name/me/mergerfs/package.nix
+++ b/pkgs/by-name/me/mergerfs/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mergerfs";
-  version = "2.41.1";
+  version = "2.42.0";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = "mergerfs";
     rev = finalAttrs.version;
-    sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
+    sha256 = "sha256-FTkJpZkrU9ALMnmeqh1w9r46x4Waq30lA8yAHg3Y54s=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [
