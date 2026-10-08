From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] pbkdf2-password-hash: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:56 +0000
Message-ID: <571730.patch.f5fd490c9f12@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/f5fd490c9f12c21d7bb12c2eaebdc3a1995fea5e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbkdf2-password-hash/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pb/pbkdf2-password-hash/package.nix b/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
index 241bc3d22c5f..e4dcf6fc2bee 100644
--- a/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
+++ b/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-n3VxmR+bjFN/mEJ/SuDYQJWcndR7QFmcVJdZhSHDdmQ=";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
