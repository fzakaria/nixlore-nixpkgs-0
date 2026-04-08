From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.linol: 0.10 -> 0.11
Date: Wed, 08 Apr 2026 08:57:52 +0000
Message-ID: <507830.patch.8d012e30b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <507830@nixpkgs.nixlore.dev>
References: <507830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507830/commits/8d012e30b6a570a6be36867f0f8a0377414435af
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/linol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index 60668a60d1d3..b478f85bcebd 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -10,7 +10,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "linol";
-  version = "0.10";
+  version = "0.11";
 
   minimalOCamlVersion = "4.14";
 
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
     owner = "c-cube";
     repo = "linol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G/5nTJd+MxPgNObKW2Hmmwn4HejQ81c3f4oVXjpNSZg=";
+    hash = "sha256-9n610J62IPUXYQ/u+WjGTtowYFKQ45wE8M7UkLdEKVM=";
   };
 
   propagatedBuildInputs = [
