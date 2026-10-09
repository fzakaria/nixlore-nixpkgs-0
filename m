From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmailctl: 0.12.0 -> 0.13.0
Date: Fri, 09 Oct 2026 05:52:20 +0000
Message-ID: <572011.patch.c819da46c60c@nixpkgs.nixlore.dev>
In-Reply-To: <572011@nixpkgs.nixlore.dev>
References: <572011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572011/commits/c819da46c60c6f626b24e26e2b874eb7bec609bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmailctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gm/gmailctl/package.nix b/pkgs/by-name/gm/gmailctl/package.nix
index 90e2a1156711..7078a5a5553d 100644
--- a/pkgs/by-name/gm/gmailctl/package.nix
+++ b/pkgs/by-name/gm/gmailctl/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gmailctl";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "mbrt";
     repo = "gmailctl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UGX+Q1AF3Y0EE2+w9fjVwSZdtM3aGlbpQpLO9d5wASo=";
+    hash = "sha256-3E45ZQShv+pdlrAfPBtz1Xc8L1GU7FaJRDdTYHitC18=";
   };
 
-  vendorHash = "sha256-VF0jDOVDOrLZBm8SAe5uGlMUOBBb+0zrnkjKkeK9VjU=";
+  vendorHash = "sha256-yyJjrqkXcRKVAM5qkd92jOp2pD3n+Gm/divTw+EyiLo=";
 
   nativeBuildInputs = [
     installShellFiles
