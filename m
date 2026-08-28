From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.hcl: 0.115.0 -> 0.115.1
Date: Fri, 28 Aug 2026 04:29:54 +0000
Message-ID: <557246.patch.c251faf6b122@nixpkgs.nixlore.dev>
In-Reply-To: <557246@nixpkgs.nixlore.dev>
References: <557246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557246/commits/c251faf6b12272bcdc9fed9e702e22fdb0a7ef20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/hcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
index ddcc4587811d..e29eb6ce7c5b 100644
--- a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_hcl";
-  version = "0.115.0";
+  version = "0.115.1";
 
   src = fetchFromGitHub {
     owner = "Yethal";
     repo = "nu_plugin_hcl";
     tag = finalAttrs.version;
-    hash = "sha256-F/JYk9dvxii3EzWr4WlrJxJvZ5rQwIFcG8KW28SpsGA=";
+    hash = "sha256-u007AbWfGQGfPoLqD76hVJ+Aei9IVpNFH6alGOeGf2w=";
   };
 
-  cargoHash = "sha256-qpIREWBy6hX5svk0SEQUeZe0HvNa11E6sh6QtS4mMCs=";
+  cargoHash = "sha256-rgh2WnU0Vcmu4tNrpteCFgTY/IJREhPAVvUi6hP8YXA=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
