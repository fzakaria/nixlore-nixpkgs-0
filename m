From: "sspans-sbp" <84081351+sspans-sbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update package.nix
Date: Wed, 15 Apr 2026 10:51:37 +0000
Message-ID: <510260.patch.17748677e6d2@nixpkgs.nixlore.dev>
In-Reply-To: <510260@nixpkgs.nixlore.dev>
References: <510260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510260/commits/17748677e6d2a9f1e39818032c2a1ce30f4c31ac
X-GitHub-Login: sspans-sbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index 0542caccaf86..056d3af467c5 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -24,7 +24,8 @@ buildNpmPackage rec {
   dontNpmBuild = true;
 
   nativeBuildInputs = [
-    python3, setuptools
+    python3
+    setuptools
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
 
