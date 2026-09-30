From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] http-nu: 0.17.2 -> 0.18.4
Date: Wed, 30 Sep 2026 03:46:35 +0000
Message-ID: <568483.patch.085561ca9e1d@nixpkgs.nixlore.dev>
In-Reply-To: <568483@nixpkgs.nixlore.dev>
References: <568483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568483/commits/085561ca9e1db87acfe84f40970819274508a08c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/http-nu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
index bbdba14dcecc..f46c7c014345 100644
--- a/pkgs/by-name/ht/http-nu/package.nix
+++ b/pkgs/by-name/ht/http-nu/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "http-nu";
-  version = "0.17.2";
+  version = "0.18.4";
 
   src = fetchFromGitHub {
     owner = "cablehead";
     repo = "http-nu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6lwc0cMTdBOY5tpBfM4RDczXFbkDppNNftQ5snPrJZA=";
+    hash = "sha256-gKqNNL1efHZjOrXTtqeGEwIlwEknKsw5dnScY3KbRi4=";
   };
 
-  cargoHash = "sha256-RkwvHB6IanfAoQVdeDqdRR+mvClj7KZufpy+kXGN/yE=";
+  cargoHash = "sha256-P6eP2PjEQTZK1WLfbsfqcDSgDN4+wmZYNYxb9NbrY9E=";
 
   nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     rustPlatform.bindgenHook
