From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libamplsolver: 1.0.1 -> 1.0.2
Date: Sun, 01 Nov 2026 11:55:45 +0000
Message-ID: <581721.patch.8924ae4542c3@nixpkgs.nixlore.dev>
In-Reply-To: <581721@nixpkgs.nixlore.dev>
References: <581721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581721/commits/8924ae4542c3c7a23d19519fef9207cad115214d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamplsolver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index e96a3604f7ec..8fc697565132 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libamplsolver";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "ampl";
     repo = "asl";
     rootDir = "src/solvers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D1hB5z6r4n6+u1oWclhIst1mXDvObmOsh1j0uocairQ=";
+    hash = "sha256-2vgs92Kv4WjEo2sRyn0zR/1lO7bq5Xm7Po4e1EF6u+0=";
   };
 
   patches = [
