From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtop: 0.10.4 -> 0.10.5
Date: Mon, 02 Nov 2026 16:40:00 +0000
Message-ID: <582305.patch.5a4e84fb2a74@nixpkgs.nixlore.dev>
In-Reply-To: <582305@nixpkgs.nixlore.dev>
References: <582305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582305/commits/5a4e84fb2a7427a2f42f8c71ca65f4a417c34e0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtop/package.nix b/pkgs/by-name/dt/dtop/package.nix
index 69eb51d96c3b..a9c9e81ac7fe 100644
--- a/pkgs/by-name/dt/dtop/package.nix
+++ b/pkgs/by-name/dt/dtop/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dtop";
-  version = "0.10.4";
+  version = "0.10.5";
 
   src = fetchFromGitHub {
     owner = "amir20";
     repo = "dtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+z1dq2NguCm4DZuLMWWaHDxVibVBzYUxMjNSbaLn+wc=";
+    hash = "sha256-6cnLjyxvOO6LDqw2/hshM8zMpQmLtwCXr+wgvdXCpRk=";
   };
 
-  cargoHash = "sha256-/4Udl6NHyL9ces24bA/2qpGzdAKUuy1GKKIO5ePDyqs=";
+  cargoHash = "sha256-ZqbbaVWXCi6dz5uBgZzH0Q+aZXdJLjLi2k7tMnZ3BFk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
