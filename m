From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocp-indent: 1.9.0 -> 1.10.0
Date: Thu, 03 Sep 2026 20:30:36 +0000
Message-ID: <559631.patch.ec9975fa12ea@nixpkgs.nixlore.dev>
In-Reply-To: <559631@nixpkgs.nixlore.dev>
References: <559631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559631/commits/ec9975fa12ead6e9d26cac9f8dd85e4e182b743f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocp-indent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocp-indent/default.nix b/pkgs/development/tools/ocaml/ocp-indent/default.nix
index b59f91a3a4d9..32166f48ea53 100644
--- a/pkgs/development/tools/ocaml/ocp-indent/default.nix
+++ b/pkgs/development/tools/ocaml/ocp-indent/default.nix
@@ -7,14 +7,14 @@
 }:
 
 buildDunePackage rec {
-  version = "1.9.0";
+  version = "1.10.0";
   pname = "ocp-indent";
 
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocp-indent";
     tag = version;
-    hash = "sha256-71dbZ8c842MYZfHad6RT0E48JlgzJSHnQgLVA5dGLv8=";
+    hash = "sha256-BJBweeWcOuiu82rp+QoLZ0QvGHAXXOJ5wkycfaxVXJQ=";
   };
 
   minimalOCamlVersion = "4.08";
