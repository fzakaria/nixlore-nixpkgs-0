From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omd_2: init at 2.0.0.alpha4
Date: Tue, 17 Nov 2026 13:42:14 +0000
Message-ID: <589518.patch.f9e6905661de@nixpkgs.nixlore.dev>
In-Reply-To: <589518@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518/commits/f9e6905661deccaed9441e5432e1b99db08cbb72
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add omd_2 as an override to the original omd package.
---
 pkgs/top-level/ocaml-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8cd34f9c30bb..b3ce023dc34f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1667,6 +1667,10 @@ let
 
         omd = callPackage ../development/ocaml-modules/omd { };
 
+        omd_2 = callPackage ../development/ocaml-modules/omd {
+          version = "2.0.0.alpha4";
+        };
+
         opam-0install-cudf = callPackage ../development/ocaml-modules/opam-0install-cudf { };
 
         opam-core = callPackage ../development/ocaml-modules/opam-core {
