From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.elpi: 3.8.0 -> dev
Date: Mon, 19 Oct 2026 19:33:28 +0000
Message-ID: <576083.patch.f2148eb2311b@nixpkgs.nixlore.dev>
In-Reply-To: <576083@nixpkgs.nixlore.dev>
References: <576083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576083/commits/f2148eb2311bc1eefab0f00b7c2b0a49263f3950
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/elpi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 8b46dc729944..aeaaa4716954 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -18,7 +18,7 @@
   rocqPackages,
   version ?
     if lib.versionAtLeast ocaml.version "4.13" then
-      "3.8.0"
+      "3.9.2"
     else if lib.versionAtLeast ocaml.version "4.08" then
       "1.20.0"
     else
