From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lem: 2025-03-13 -> 2026-05-01
Date: Sat, 02 May 2026 02:22:36 +0000
Message-ID: <515711.patch.bf4ce16a634f@nixpkgs.nixlore.dev>
In-Reply-To: <515711@nixpkgs.nixlore.dev>
References: <515711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515711/commits/bf4ce16a634f3f0403b3ca842d9b4a491913ae6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
index dd711fb3d258..53ac6550d222 100644
--- a/pkgs/development/ocaml-modules/lem/default.nix
+++ b/pkgs/development/ocaml-modules/lem/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-lem";
-  version = "2025-03-13";
+  version = "2026-05-01";
 
   src = fetchFromGitHub {
     owner = "rems-project";
     repo = "lem";
     rev = version;
-    hash = "sha256-ZV2OiFonMlNzqtsumMQ8jzY9/ATaZxiNHZ7JzOfGluY=";
+    hash = "sha256-nIxx2fWst4nTOon+fEy4DOWefjZs62qb6/8ywnwn+vE=";
   };
 
   nativeBuildInputs = [
