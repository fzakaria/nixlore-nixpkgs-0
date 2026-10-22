From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] grpc: 1.84.0 -> 1.84.1
Date: Thu, 22 Oct 2026 23:25:59 +0000
Message-ID: <577567.patch.935f7746d61c@nixpkgs.nixlore.dev>
In-Reply-To: <577567@nixpkgs.nixlore.dev>
References: <577567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577567/commits/935f7746d61c4ca74c6696772fed9ace38ddc6ce
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 8bfa60212f28..44efb2a1ecf7 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -25,7 +25,7 @@
 # nixpkgs-update: no auto update
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc";
-  version = "1.84.0"; # N.B: if you change this, please update:
+  version = "1.84.1"; # N.B: if you change this, please update:
   # pythonPackages.grpcio
   # pythonPackages.grpcio-channelz
   # pythonPackages.grpcio-health-checking
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cuNa/Juh8/whghdtbSaEDMqGRASt6vbzeEtHp34STrc=";
+    hash = "sha256-+QV48Mf4TZPwqBbvAhNYwDMiYBaMtu+3cUh690EUknI=";
     fetchSubmodules = true;
   };
 
