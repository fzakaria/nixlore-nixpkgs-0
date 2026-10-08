From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] cqlsh-rs: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:14 +0000
Message-ID: <571730.patch.51c16d92379b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/51c16d92379bb46f46bd8103a71def21d525d13b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cqlsh-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cq/cqlsh-rs/package.nix b/pkgs/by-name/cq/cqlsh-rs/package.nix
index 02510c4409f5..693478605d9d 100644
--- a/pkgs/by-name/cq/cqlsh-rs/package.nix
+++ b/pkgs/by-name/cq/cqlsh-rs/package.nix
@@ -20,7 +20,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-dLHziQjQ25xMSunPgXdDFfziONb7iIEhmx9FX4A8i6w=";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   nativeBuildInputs = [ installShellFiles ];
