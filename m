From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: fix vendorHash
Date: Sun, 26 Jul 2026 06:41:09 +0000
Message-ID: <545860.patch.5f9ab4dd7367@nixpkgs.nixlore.dev>
In-Reply-To: <545860@nixpkgs.nixlore.dev>
References: <545860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545860/commits/5f9ab4dd736783c5d05ecd39ba9829b6c4792f76
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4ad8bf26d4891875d610e965ac1b6d4ff9752f68 bumped
1.98.5 to 1.98.9 cherry-picking from cf8f9a948b90e9f579dedfb01d355aa7189d3df5 (1.98.9)
but forgot to update the vendor hash which was done in fa0c4ce8335a4f649b904d1bbe4ec3c1193b44bb (1.98.8).
---
 pkgs/by-name/ta/tailscale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 6d6c8caffd8d..502f4e641716 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-K8eQU/f5s6azGoOwN/0efmkP184t25aHBm5uZZNjIFg=";
   };
 
-  vendorHash = "sha256-mbxLXR2TBgiwyVGfLmMR5xWk+0f66mPDas95Wla70Lk=";
+  vendorHash = "sha256-Sd2iLJ7eDfDYdIRuW4xuiKgzhQWJWGAnz97FJWrVRlE=";
 
   nativeBuildInputs = [
     makeWrapper
