From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.cmdliner-stdlib: drop extraneous minimalOCamlVersion
Date: Tue, 18 Aug 2026 11:41:03 +0000
Message-ID: <553889.patch.5c8ba696a3e8@nixpkgs.nixlore.dev>
In-Reply-To: <553889@nixpkgs.nixlore.dev>
References: <553889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553889/commits/5c8ba696a3e8aaa2a2868a81494bbd1a26eccf32
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix b/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
index 88db8967f814..1a4185cd4d44 100644
--- a/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
+++ b/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
@@ -9,8 +9,6 @@ buildDunePackage (finalAttrs: {
   pname = "cmdliner-stdlib";
   version = "1.0.1";
 
-  minimalOCamlVersion = "4.08";
-
   src = fetchurl {
     url = "https://github.com/mirage/cmdliner-stdlib/releases/download/${finalAttrs.version}/cmdliner-stdlib-${finalAttrs.version}.tbz";
     hash = "sha256-GbW5Y8Ibb+mNL2LkBOU2EcO8x7r1OO/QH1mO+Sgleq4=";
