From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzim: 9.8.1 -> 9.8.2
Date: Thu, 20 Aug 2026 22:08:53 +0000
Message-ID: <554832.patch.24d2dcc622d4@nixpkgs.nixlore.dev>
In-Reply-To: <554832@nixpkgs.nixlore.dev>
References: <554832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554832/commits/24d2dcc622d43d24f84ef0f2536f50bf1fce0fb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzim/package.nix b/pkgs/by-name/li/libzim/package.nix
index acaaa36ff43a..b5069a4bbc99 100644
--- a/pkgs/by-name/li/libzim/package.nix
+++ b/pkgs/by-name/li/libzim/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libzim";
-  version = "9.8.1";
+  version = "9.8.2";
 
   src = fetchFromGitHub {
     owner = "openzim";
     repo = "libzim";
     tag = finalAttrs.version;
-    hash = "sha256-XgUB3Nrz7qTinf9Xp1k+R8b+AfzpMAFlFUV6mej7TDU=";
+    hash = "sha256-62pOuWI6l11PMoyumQzAZVd3f5vag1jtm8TSBsRi4sE=";
   };
 
   nativeBuildInputs = [
