From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] pbkdf2-password-hash: Enable strictDeps
Date: Sun, 02 Aug 2026 03:06:54 +0000
Message-ID: <548300.patch.ba494d5a9c5a@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/ba494d5a9c5adfb4007500be6b6ce546c921c737
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/pb/pbkdf2-password-hash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pb/pbkdf2-password-hash/package.nix b/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
index e4dcf6fc2bee..241bc3d22c5f 100644
--- a/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
+++ b/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
@@ -16,6 +16,7 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-n3VxmR+bjFN/mEJ/SuDYQJWcndR7QFmcVJdZhSHDdmQ=";
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
