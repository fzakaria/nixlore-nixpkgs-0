From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ssl: 0.8.0 -> 0.8.1
Date: Mon, 02 Nov 2026 04:34:49 +0000
Message-ID: <582089.patch.5aec0b58ed3a@nixpkgs.nixlore.dev>
In-Reply-To: <582089@nixpkgs.nixlore.dev>
References: <582089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582089/commits/5aec0b58ed3a6919c7d88ccf3e3ea4cb371ba8cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index 842a0b351179..732f0b01868c 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -11,7 +11,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ssl";
-  version = "0.8.0";
+  version = "0.8.1";
 
   minimalOCamlVersion = "4.12";
 
@@ -19,7 +19,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-ssl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bju77cRwfzxer1VlRN+GLt0wkKbjPIsIQcOTT4zpgU8=";
+    hash = "sha256-SqIklmWpriTV/r1tcI3y/7jGI48Cjk6PtczoQORnE38=";
   };
 
   nativeBuildInputs = [ pkg-config ];
