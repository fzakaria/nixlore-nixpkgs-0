From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc_cli: 1.85.2 -> 1.86.0
Date: Wed, 25 Nov 2026 01:18:35 +0000
Message-ID: <592772.patch.ece3ff15e409@nixpkgs.nixlore.dev>
In-Reply-To: <592772@nixpkgs.nixlore.dev>
References: <592772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592772/commits/ece3ff15e409aac7703eef84b2380ea9160fc20a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc_cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc_cli/package.nix b/pkgs/by-name/gr/grpc_cli/package.nix
index b0932d94f0f5..d285e7a93138 100644
--- a/pkgs/by-name/gr/grpc_cli/package.nix
+++ b/pkgs/by-name/gr/grpc_cli/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc_cli";
-  version = "1.85.2";
+  version = "1.86.0";
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+/MeLfX8OKnh+qG+zI98aC8M59icyZ9uMDvQkyvrBBw=";
+    hash = "sha256-DnixenFk88oFm5l8BfReP6tJh+2d1TRG2Hb8T6kILQU=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
