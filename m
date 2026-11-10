From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] daikhan: 0.1-alpha5 -> 0.1-alpha7
Date: Tue, 10 Nov 2026 04:07:23 +0000
Message-ID: <585905.patch.a0ec3760c168@nixpkgs.nixlore.dev>
In-Reply-To: <585905@nixpkgs.nixlore.dev>
References: <585905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585905/commits/a0ec3760c168c5bbfad20aa70510c5da5eb4ea9d
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/daikhan/daikhan/-/blob/0.1-alpha7/NEWS
---
 pkgs/by-name/da/daikhan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index 067c56fd3fdf..a5eddab39b9a 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "daikhan";
-  version = "0.1-alpha5";
+  version = "0.1-alpha7";
 
   src = fetchFromGitLab {
     owner = "daikhan";
     repo = "daikhan";
     tag = finalAttrs.version;
-    hash = "sha256-pnvpjb/NqktZJJp3pkVpgYnJJzq+790CcmiVbDUQ4bs=";
+    hash = "sha256-6Y2+4WUrbtzHin0UhTy6Iw4J7eY1glZU9CCv2mv10gI=";
   };
 
   nativeBuildInputs = [
