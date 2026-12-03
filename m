From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: 4.2.2 -> 4.2.3
Date: Thu, 03 Dec 2026 08:11:43 +0000
Message-ID: <596962.patch.49defc5cda47@nixpkgs.nixlore.dev>
In-Reply-To: <596962@nixpkgs.nixlore.dev>
References: <596962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596962/commits/49defc5cda479bcf7cc99838199d95b53fbd4db3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-tss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpm2-tss/package.nix b/pkgs/by-name/tp/tpm2-tss/package.nix
index 7dec13e4bd44..b395466b65a6 100644
--- a/pkgs/by-name/tp/tpm2-tss/package.nix
+++ b/pkgs/by-name/tp/tpm2-tss/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-tss";
-  version = "4.2.2";
+  version = "4.2.3";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = "tpm2-tss";
     tag = finalAttrs.version;
-    hash = "sha256-+/eAa1yJZlwrkhVyZ4pFklAK1dW6LdbPOZB7XVtJVT0=";
+    hash = "sha256-+d1HDD+UVM0ULcARJ2E2eBtUYe127CmHN4FAyTh7VT0=";
   };
 
   outputs = [
