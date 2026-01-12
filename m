From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.posix-base: 2.2.0 -> 4.0.1
Date: Mon, 12 Jan 2026 20:13:56 +0000
Message-ID: <479467.patch.97d5ea376ef8@nixpkgs.nixlore.dev>
In-Reply-To: <479467@nixpkgs.nixlore.dev>
References: <479467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479467/commits/97d5ea376ef80c50c8d0fb514e205b93cc55de8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index 6d0cd879d4e2..52c150f13579 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage rec {
   pname = "posix-base";
-  version = "2.2.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
     tag = "v${version}";
-    hash = "sha256-JKJIiuo4lW8DmcK1mJlT22784J1NS2ig860jDbRIjIo=";
+    hash = "sha256-JC4xLxSLXahR6TDFZzgYMJfussETZ4SRCmbsytPgJxg=";
   };
 
   minimalOCamlVersion = "4.08";
