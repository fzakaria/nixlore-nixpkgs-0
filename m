From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-enum: 0.9.4 -> 0.9.5
Date: Tue, 22 Sep 2026 04:57:19 +0000
Message-ID: <565725.patch.0b6b780f6234@nixpkgs.nixlore.dev>
In-Reply-To: <565725@nixpkgs.nixlore.dev>
References: <565725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565725/commits/0b6b780f62340aadaf6e39a4f6912231cb122d9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-enum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
index 85478039dc05..5d422b4e9e90 100644
--- a/pkgs/by-name/go/go-enum/package.nix
+++ b/pkgs/by-name/go/go-enum/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-enum";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "abice";
     repo = "go-enum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fFMTnbQ6RUGxvANHveB1YrXlppgUVTJIRB4v1sV3GH8=";
+    hash = "sha256-pEBx5292R8X06TLpv8kboNafiEfq9NWXvUoVVVQ0DVg=";
   };
 
-  vendorHash = "sha256-hGfwb0GZCxc3EQWvxs7/fNVEVGGQE2I0B+MMaH7ecPM=";
+  vendorHash = "sha256-NK4IeOmpzioo7c9PrncgwhCsIyt31sMnkv7qjuJbREo=";
 
   __structuredAttrs = true;
 
