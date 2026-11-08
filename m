From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfswolf: 1.2.0 -> 1.3.1
Date: Sun, 08 Nov 2026 00:37:29 +0000
Message-ID: <584773.patch.a34b86d9ca30@nixpkgs.nixlore.dev>
In-Reply-To: <584773@nixpkgs.nixlore.dev>
References: <584773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584773/commits/a34b86d9ca30fa72a68d63ba6088d91f1cfa9ec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfswolf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfswolf/package.nix b/pkgs/by-name/nf/nfswolf/package.nix
index ac270a103c56..1ede7cd5166a 100644
--- a/pkgs/by-name/nf/nfswolf/package.nix
+++ b/pkgs/by-name/nf/nfswolf/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nfswolf";
-  version = "1.2.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "StrongWind1";
     repo = "NFSWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E46Q9tLMuhPbt51MYnK1VcgjVi2v0LoYwC0iUZXoOTk=";
+    hash = "sha256-p33WLhqUYqcwDGDJ9Wxm/5aU4ZKj6YqcCr245Y+1Mo0=";
   };
 
-  cargoHash = "sha256-PfAw8gTRA8HJcNzJczFgDahhgHJ2bCFguTPR+OqzZ2g=";
+  cargoHash = "sha256-vNKglAwJSxNOeMzN7a1lJ6vOIU67ja8BqUTOstqn/T0=";
 
   nativeBuildInputs = [ pkg-config ];
 
