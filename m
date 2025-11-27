From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mrmime: 0.7.0 -> 0.7.1
Date: Thu, 27 Nov 2025 19:31:02 +0000
Message-ID: <465716.patch.b4260446f75c@nixpkgs.nixlore.dev>
In-Reply-To: <465716@nixpkgs.nixlore.dev>
References: <465716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465716/commits/b4260446f75c869a5c42555c0d51928ff9e90f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mrmime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
index c7fa461a364a..131762bc4b7f 100644
--- a/pkgs/development/ocaml-modules/mrmime/default.nix
+++ b/pkgs/development/ocaml-modules/mrmime/default.nix
@@ -26,11 +26,11 @@
 
 buildDunePackage rec {
   pname = "mrmime";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/mrmime/releases/download/v${version}/mrmime-${version}.tbz";
-    hash = "sha256-w23xtro9WgyLLwqdwfqLMN/ZDqwpvFcEvurbsqnsJLc=";
+    hash = "sha256-H8VODo9SmHe9zLRUhL99cAm0Lp6jz7hVG5jDHip1/Ls=";
   };
 
   propagatedBuildInputs = [
