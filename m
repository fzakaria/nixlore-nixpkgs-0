From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gptcommit: 0.5.17 -> 0.6.0
Date: Tue, 29 Sep 2026 21:19:08 +0000
Message-ID: <568390.patch.506cdaeeee97@nixpkgs.nixlore.dev>
In-Reply-To: <568390@nixpkgs.nixlore.dev>
References: <568390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568390/commits/506cdaeeee9781ed18a7bd9cd705ed46ac0d74a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gptcommit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gptcommit/package.nix b/pkgs/by-name/gp/gptcommit/package.nix
index dfcf46a392f1..f9cad5801fdd 100644
--- a/pkgs/by-name/gp/gptcommit/package.nix
+++ b/pkgs/by-name/gp/gptcommit/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gptcommit";
-  version = "0.5.17";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "zurawiki";
     repo = "gptcommit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MB78QsJA90Au0bCUXfkcjnvfPagTPZwFhFVqxix+Clw=";
+    hash = "sha256-gMu59i/Gx6NINMnX2OMHjOsRnz6mE13dEci8YJFlm+M=";
   };
 
-  cargoHash = "sha256-PFpc9z45k0nlWEyjDDKG/U8V7EwR5b8rHPV4CmkRers=";
+  cargoHash = "sha256-t+rlUBUndj1iM4Y7K03zfDEOC5Z0KEWcOcurv5SKJ3c=";
 
   nativeBuildInputs = [ pkg-config ];
 
