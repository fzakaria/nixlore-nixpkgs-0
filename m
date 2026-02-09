From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocp-browser: 1.4.0 -> 1.4.1
Date: Mon, 09 Feb 2026 15:05:51 +0000
Message-ID: <488754.patch.f1bac17e5471@nixpkgs.nixlore.dev>
In-Reply-To: <488754@nixpkgs.nixlore.dev>
References: <488754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488754/commits/f1bac17e5471e14d11de478d62c31681e2bfc71a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocp-browser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
index f9b737814193..af70b8bc4201 100644
--- a/pkgs/development/tools/ocaml/ocp-browser/default.nix
+++ b/pkgs/development/tools/ocaml/ocp-browser/default.nix
@@ -12,7 +12,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocp-browser";
-  version = "1.4.0";
+  version = "1.4.1";
 
   minimalOCamlVersion = "4.08";
 
@@ -20,7 +20,7 @@ buildDunePackage (finalAttrs: {
     owner = "OCamlPro";
     repo = "ocp-index";
     tag = finalAttrs.version;
-    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
+    hash = "sha256-B8D3p9Cj67Cb+AH06jg+kJJiaM/ejnsSsQk1yHRmDqU=";
   };
 
   nativeBuildInputs = [ cppo ];
