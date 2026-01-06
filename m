From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving_qcheck: 0.7 -> 0.9
Date: Tue, 06 Jan 2026 15:42:00 +0000
Message-ID: <477473.patch.d1acfd401943@nixpkgs.nixlore.dev>
In-Reply-To: <477473@nixpkgs.nixlore.dev>
References: <477473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477473/commits/d1acfd401943eb25b6a89aba7333fd9a2177bdee
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/qcheck/ppx_deriving_qcheck.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix b/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
index 61949197177d..29b11471ab80 100644
--- a/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
+++ b/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
@@ -11,9 +11,9 @@ let
   param =
     if lib.versionAtLeast ppxlib.version "0.36" then
       {
-        version = "0.7";
-        tag = "v0.25";
-        hash = "sha256-Z89jJ21zm89wb9m5HthnbHdnE9iXLyaH9k8S+FAWkKQ=";
+        version = "0.9";
+        tag = "v0.91";
+        hash = "sha256-ToF+bRbiq1P5YaGOKiW//onJDhxaxmnaz9/JbJ82OWM=";
       }
     else
       {
