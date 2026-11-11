From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svix-cli: 2.8.0 -> 2.11.2
Date: Wed, 11 Nov 2026 00:14:13 +0000
Message-ID: <586491.patch.c6682722b316@nixpkgs.nixlore.dev>
In-Reply-To: <586491@nixpkgs.nixlore.dev>
References: <586491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586491/commits/c6682722b3160abef6451b3f8f6a0135a5502054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svix-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
index c398e7b2852d..cd264e4c58e8 100644
--- a/pkgs/by-name/sv/svix-cli/package.nix
+++ b/pkgs/by-name/sv/svix-cli/package.nix
@@ -8,18 +8,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "svix-cli";
-  version = "2.8.0";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "svix";
     repo = "svix-webhooks";
     rev = "v${version}";
-    hash = "sha256-uMqutf42/clBgDKb67FnSlyexH3SAe7rE1MJAKkZWZg=";
+    hash = "sha256-/D4hZAEoJyQFCAUxGovcjG37y7ZhfYk/4crzkRl/7jc=";
   };
 
   sourceRoot = "${src.name}/svix-cli";
 
-  cargoHash = "sha256-hDRHsKMAs/5+giGJZcbgeHY2gnA8NoZZKFCcbHmz++4=";
+  cargoHash = "sha256-ZkUqZmbpkM+jXXgBPn+UI5+AFqDoI+IhIaxJT5pi4aA=";
 
   nativeBuildInputs = [ pkg-config ];
 
