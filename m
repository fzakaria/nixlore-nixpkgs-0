From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OCaml documentation: remove reference to useDune2
Date: Fri, 05 Dec 2025 06:46:24 +0000
Message-ID: <468024.patch.54e8de7b2408@nixpkgs.nixlore.dev>
In-Reply-To: <468024@nixpkgs.nixlore.dev>
References: <468024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468024/commits/54e8de7b2408889df25c2213a956f2d2c01ac718
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.section.md | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 55739e652aad..d09e35c3a84b 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -45,10 +45,7 @@ Here is a simple package example.
 
 - It also accepts a `duneVersion` parameter (valid values are `"2"`, and
   `"3"`). The recommended practice is to set it only if you don't want the
-  default value and/or it depends on something else like package version. You
-  might see a not-supported argument `useDune2`. The behavior was `useDune2 =
-  true;` => `duneVersion = "2";` and `useDune2 = false;` => `duneVersion =
-  "1";`. It was used at the time when dune3 didn't exist.
+  default value and/or it depends on something else like package version.
 
 - It sets the optional `doCheck` attribute such that tests will be run with
   `dune runtest -p angstrom` after the build (`dune build -p angstrom`) is
