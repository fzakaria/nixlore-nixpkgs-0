From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/53] ocamlPackages.rio: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:51 +0000
Message-ID: <514908.patch.f01053865e93@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/f01053865e93ecfc39d11a45d532cc05b365e0e3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/rio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/rio/default.nix b/pkgs/development/ocaml-modules/rio/default.nix
index ed82f82fd30e..e705007d570e 100644
--- a/pkgs/development/ocaml-modules/rio/default.nix
+++ b/pkgs/development/ocaml-modules/rio/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
   minimalOCamlVersion = "5.1";
 
   src = fetchurl {
-    url = "https://github.com/riot-ml/riot/releases/download/${version}/riot-${version}.tbz";
+    url = "https://github.com/leostera/riot/releases/download/${version}/riot-${version}.tbz";
     hash = "sha256-SsiDz53b9bMIT9Q3IwDdB3WKy98WSd9fiieU41qZpeE=";
   };
 
@@ -22,8 +22,8 @@ buildDunePackage rec {
 
   meta = {
     description = "Ergonomic, composable, efficient read/write streams";
-    homepage = "https://github.com/riot-ml/riot";
-    changelog = "https://github.com/riot-ml/riot/blob/${version}/CHANGES.md";
+    homepage = "https://github.com/leostera/riot";
+    changelog = "https://github.com/leostera/riot/blob/${version}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
