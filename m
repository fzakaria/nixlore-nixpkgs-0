From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave-search-cli: 1.5.0 -> 1.6.0
Date: Tue, 25 Aug 2026 18:39:20 +0000
Message-ID: <556485.patch.9c8994c0763a@nixpkgs.nixlore.dev>
In-Reply-To: <556485@nixpkgs.nixlore.dev>
References: <556485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556485/commits/9c8994c0763a9d2678dc22ad7b159368e0393085
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave-search-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brave-search-cli/package.nix b/pkgs/by-name/br/brave-search-cli/package.nix
index 8e5b0c5e575b..ad10fa2dfca6 100644
--- a/pkgs/by-name/br/brave-search-cli/package.nix
+++ b/pkgs/by-name/br/brave-search-cli/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brave-search-cli";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "brave";
     repo = "brave-search-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9be8CdS92src2f56sIfYe8UaN3LWxtMGbrTvqzFw08U=";
+    hash = "sha256-Fz4cE8gLGoVTOISPBVUlpEAKFqyl0QXyb0nG9csTKUs=";
   };
 
-  cargoHash = "sha256-GA9qKuFh1YOaUPuAQ//VJqScLJaqxHIyLl/TDnOTsdY=";
+  cargoHash = "sha256-hsCpMYXPNYkpIC5FKVBRQuHsBrYWRhj/K5a6x+jxj6Y=";
 
   passthru.updateScript = nix-update-script { };
 
