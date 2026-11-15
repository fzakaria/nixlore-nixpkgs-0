From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrs: 0.12.0 -> 0.12.1
Date: Sun, 15 Nov 2026 13:10:09 +0000
Message-ID: <588594.patch.edbfd045ff19@nixpkgs.nixlore.dev>
In-Reply-To: <588594@nixpkgs.nixlore.dev>
References: <588594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588594/commits/edbfd045ff194b91700e1d4303286fe6c8bce1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/electrs/package.nix b/pkgs/by-name/el/electrs/package.nix
index 64f21b630ec6..bf7ee298b7b0 100644
--- a/pkgs/by-name/el/electrs/package.nix
+++ b/pkgs/by-name/el/electrs/package.nix
@@ -12,18 +12,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "electrs";
-  version = "0.12.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "romanz";
     repo = "electrs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jsZ1rgIjw4M2IM57wJGk0MLV74npm51vAeunGTm/aCI=";
+    hash = "sha256-Z/Pl3AGXGU6WY/mre1rH4UXQ5qaaYv1Bbi9qpYQxsUA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-0DfrN6LOT4FQ6nU1lRgwlDAP6EBtbUds4RrZTXkSgsI=";
+    hash = "sha256-8UFZSg2nOjIBJ0dtudNh4Lo/AZFkq5BxN9GSI6eFd/Q=";
   };
 
   # needed for librocksdb-sys
