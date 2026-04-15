From: "sspans-sbp" <84081351+sspans-sbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update package.nix
Date: Wed, 15 Apr 2026 10:51:36 +0000
Message-ID: <510260.patch.37a3904f09fc@nixpkgs.nixlore.dev>
In-Reply-To: <510260@nixpkgs.nixlore.dev>
References: <510260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510260/commits/37a3904f09fcea11973628dde77e302d590410ed
X-GitHub-Login: sspans-sbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index 030743546f27..0542caccaf86 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -24,7 +24,7 @@ buildNpmPackage rec {
   dontNpmBuild = true;
 
   nativeBuildInputs = [
-    python3
+    python3, setuptools
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
 
