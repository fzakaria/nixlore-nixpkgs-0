From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.zstandard:_0.17.0_=E2=86=92_0.17.1?=
Date: Thu, 29 Oct 2026 23:00:26 +0000
Message-ID: <580716.patch.d010556a06a6@nixpkgs.nixlore.dev>
In-Reply-To: <580716@nixpkgs.nixlore.dev>
References: <580716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580716/commits/d010556a06a61d18aac195248fbca39667769e97
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index e37d9c284622..d2f60e5f69fa 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -2304,7 +2304,8 @@ with self;
 
   zstandard = janePackage {
     pname = "zstandard";
-    hash = "sha256-EUI7fnN8ZaM1l0RBsgSAMWO+VXA8VoCv/lO5kcj+j4E=";
+    version = "0.17.1";
+    hash = "sha256-xGwKQOv2mSBKf1LfNtQpb6htGRVbNPujKhjMEVHvsxU=";
     meta.description = "OCaml bindings to Zstandard";
     buildInputs = [ ppx_jane ];
     propagatedBuildInputs = [
