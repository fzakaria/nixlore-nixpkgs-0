From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtop: 0.10.5 -> 0.11.3
Date: Sat, 14 Nov 2026 07:25:39 +0000
Message-ID: <587998.patch.68fb4ef28bdf@nixpkgs.nixlore.dev>
In-Reply-To: <587998@nixpkgs.nixlore.dev>
References: <587998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587998/commits/68fb4ef28bdfd472c9f2a22432e8f27f064d34c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtop/package.nix b/pkgs/by-name/dt/dtop/package.nix
index a9c9e81ac7fe..8a4d064a04eb 100644
--- a/pkgs/by-name/dt/dtop/package.nix
+++ b/pkgs/by-name/dt/dtop/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dtop";
-  version = "0.10.5";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "amir20";
     repo = "dtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6cnLjyxvOO6LDqw2/hshM8zMpQmLtwCXr+wgvdXCpRk=";
+    hash = "sha256-Xd1w5+gEX9h9trXYR3JzoNrrKisuc3cGTK1Mv5H4ugo=";
   };
 
-  cargoHash = "sha256-ZqbbaVWXCi6dz5uBgZzH0Q+aZXdJLjLi2k7tMnZ3BFk=";
+  cargoHash = "sha256-4PjSHRvLXkRfJOZXcmCZoZjqU9idefDBexu8czSe6qE=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
