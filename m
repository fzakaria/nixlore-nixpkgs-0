From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave-search-cli: 1.5.0 -> 1.8.0
Date: Thu, 27 Aug 2026 21:32:52 +0000
Message-ID: <557175.patch.0f8111340bd0@nixpkgs.nixlore.dev>
In-Reply-To: <557175@nixpkgs.nixlore.dev>
References: <557175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557175/commits/0f8111340bd0fbed1d75d2688f1e4f748e7c4116
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave-search-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brave-search-cli/package.nix b/pkgs/by-name/br/brave-search-cli/package.nix
index 8e5b0c5e575b..a55baddfa1a1 100644
--- a/pkgs/by-name/br/brave-search-cli/package.nix
+++ b/pkgs/by-name/br/brave-search-cli/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brave-search-cli";
-  version = "1.5.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "brave";
     repo = "brave-search-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9be8CdS92src2f56sIfYe8UaN3LWxtMGbrTvqzFw08U=";
+    hash = "sha256-Q/rr1zyUNq0Qza5WA0S+JQBGL8IyZiQjZ1403Q7FXSI=";
   };
 
-  cargoHash = "sha256-GA9qKuFh1YOaUPuAQ//VJqScLJaqxHIyLl/TDnOTsdY=";
+  cargoHash = "sha256-NBaCjGg3vJA1Yrg8Y2c+6xVm04hwBsMA17PeCnOIRa8=";
 
   passthru.updateScript = nix-update-script { };
 
