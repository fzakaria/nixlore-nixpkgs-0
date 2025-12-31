From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pyml: fix hash mismatch error
Date: Wed, 31 Dec 2025 05:40:03 +0000
Message-ID: <475491.patch.2173e50ba6fb@nixpkgs.nixlore.dev>
In-Reply-To: <475491@nixpkgs.nixlore.dev>
References: <475491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475491/commits/2173e50ba6fb0411e44eebee076c93d9c0408462
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pyml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
index 8f5553ffa59e..4067588ab713 100644
--- a/pkgs/development/ocaml-modules/pyml/default.nix
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "ocamllibs";
     repo = "pyml";
     tag = version;
-    hash = "sha256-WPtmj9EEs7P72OXWJg1syIrbLuh7u4V4W4nyozXmSa0=";
+    hash = "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=";
   };
 
   buildInputs = [
