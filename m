From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] ocamlPackages.domain-local-timeout: disable checks for OCaml 5.0
Date: Wed, 31 Dec 2025 09:58:18 +0000
Message-ID: <475538.patch.f053ac454d00@nixpkgs.nixlore.dev>
In-Reply-To: <475538@nixpkgs.nixlore.dev>
References: <475538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475538/commits/f053ac454d0023f2e804e1ce6b80bd68aa0ab88f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/domain-local-timeout/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/domain-local-timeout/default.nix b/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
index 50d33a063d81..e289f3ad7940 100644
--- a/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
@@ -28,7 +28,7 @@ buildDunePackage rec {
     thread-table
   ];
 
-  doCheck = lib.versionAtLeast ocaml.version "5.0";
+  doCheck = lib.versionAtLeast ocaml.version "5.1";
   nativeCheckInputs = [ mdx.bin ];
   checkInputs = [
     alcotest
