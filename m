From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sequoia-sq: enable structuredAttrs and strictDeps
Date: Tue, 14 Jul 2026 02:08:52 +0000
Message-ID: <541659.patch.adf9c9fe56cf@nixpkgs.nixlore.dev>
In-Reply-To: <541659@nixpkgs.nixlore.dev>
References: <541659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541659/commits/adf9c9fe56cf0a4480a7b0b4ca294f8bbb2c2bd5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sq/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index f7fcabf05a9e..7345fdf7f24d 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -25,6 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-I6hPpRpILV+iU9erfVBQOXuICx4IvWvGyHWdep7jRm4=";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
