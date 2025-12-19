From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cunicu: migrate src to codeberg
Date: Fri, 19 Dec 2025 04:25:05 +0000
Message-ID: <472270.patch.d25368c70711@nixpkgs.nixlore.dev>
In-Reply-To: <472270@nixpkgs.nixlore.dev>
References: <472270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472270/commits/d25368c707115cc1229185b110e8bd67603bcd8f
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index ea6e16c32300..75bb5851609a 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchFromGitHub,
+  fetchFromGitea,
   installShellFiles,
   versionCheckHook,
   protobuf,
@@ -14,7 +14,8 @@ buildGoModule rec {
   pname = "cunicu";
   version = "0.12.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "cunicu";
     repo = "cunicu";
     rev = "v${version}";
