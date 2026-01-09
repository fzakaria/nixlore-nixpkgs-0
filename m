From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.camlp4: add 5.4 support
Date: Fri, 09 Jan 2026 20:58:57 +0000
Message-ID: <478532.patch.cb589d4c9816@nixpkgs.nixlore.dev>
In-Reply-To: <478532@nixpkgs.nixlore.dev>
References: <478532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478532/commits/cb589d4c98165f99cbf0d7f2690174f287a58d31
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/camlp4/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
index 1b6674f1c7ce..4f0a11ab5467 100644
--- a/pkgs/development/tools/ocaml/camlp4/default.nix
+++ b/pkgs/development/tools/ocaml/camlp4/default.nix
@@ -9,7 +9,7 @@
   findlib,
 }:
 
-if lib.versionAtLeast ocaml.version "5.4" then
+if lib.versionAtLeast ocaml.version "5.5" then
   throw "camlp4 is not available for OCaml ${ocaml.version}"
 else
 
@@ -84,6 +84,10 @@ else
           version = "5.3";
           sha256 = "sha256-V/kKhTP9U4jWDFuQKuB7BS3XICg1lq/2Avj7UJR55+k=";
         };
+        "5.4" = {
+          version = "5.4";
+          sha256 = "sha256-7FsKEr0cRVF4LIOvROWMyXBefRTBaS66ZqwtP2VLefM=";
+        };
       }
       .${ocaml.meta.branch};
   in
