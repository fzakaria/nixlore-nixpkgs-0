From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] blender: set meta.donationPage
Date: Wed, 27 May 2026 22:43:59 +0000
Message-ID: <525053.patch.0075994472ea@nixpkgs.nixlore.dev>
In-Reply-To: <525053@nixpkgs.nixlore.dev>
References: <525053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525053/commits/0075994472eaead3f4a95f3891bd37ef650171fe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bl/blender/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index b4ee49c517aa..1648132e83e6 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -452,6 +452,7 @@ stdenv'.mkDerivation (finalAttrs: {
     # say: "We've decided to cancel the BL offering for an indefinite period."
     # OptiX, enabled with cudaSupport, is non-free.
     license = with lib.licenses; [ gpl2Plus ] ++ lib.optional cudaSupport nvidiaCudaRedist;
+    donationPage = "https://fund.blender.org/";
 
     platforms = [
       "aarch64-linux"
