From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sort-derives: 0.14.0 -> 0.14.1
Date: Thu, 22 Oct 2026 12:04:48 +0000
Message-ID: <577338.patch.c24c63a1760c@nixpkgs.nixlore.dev>
In-Reply-To: <577338@nixpkgs.nixlore.dev>
References: <577338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577338/commits/c24c63a1760cb08c19a1f688fd56554ec3da38b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sort-derives/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
index a11702ffd9a7..251e96bbb123 100644
--- a/pkgs/by-name/ca/cargo-sort-derives/package.nix
+++ b/pkgs/by-name/ca/cargo-sort-derives/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-sort-derives";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "cargo-sort-derives";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AOoltabANFWxaI0jeAR+XNk4qn6y2UujGWNFbNakfoo=";
+    hash = "sha256-BFIsgoAierFgcwtXeeapZLZ/Ujc4xiEBf064qP+MKgc=";
   };
 
-  cargoHash = "sha256-Mwgscv6VrrVBArV05V+xGmaWuWqvr3kG8QZYO5S+vOE=";
+  cargoHash = "sha256-5w5en18/Yyd+ZwB3tLTPZdylSL95MyxvNC3doT2lDB0=";
 
   meta = {
     description = "Cargo subcommand to sort derive attributes";
