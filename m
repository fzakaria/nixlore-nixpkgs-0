From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: 3.1.2 -> 3.2.0
Date: Thu, 19 Nov 2026 09:15:39 +0000
Message-ID: <590292.patch.8d9ac67e6bff@nixpkgs.nixlore.dev>
In-Reply-To: <590292@nixpkgs.nixlore.dev>
References: <590292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590292/commits/8d9ac67e6bffaf31143c752253f4e91b76f7b83f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/01mf02/jaq/compare/v3.1.2...v3.2.0

Changelog: https://github.com/01mf02/jaq/releases/tag/v3.2.0
---
 pkgs/by-name/ja/jaq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 584deb5710af..c4ddd1e6a628 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "3.1.2";
+  version = "3.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aUmJxZaILF2r/w2iXty9ZeRMqqIytQtJOnwPvTLeQFA=";
+    hash = "sha256-1WFGrORD70f9cB34p0pwcOHiqMR5DfdccoxANqkibzk=";
   };
 
-  cargoHash = "sha256-zU7LNHoUK1H+BoK5KvOF59lyfc1Vy2TxbaaCiQ6/H9E=";
+  cargoHash = "sha256-Fpeu6NX9zRX4rAVN9F/zQJE6FX7DHCiMFImIFlsKYqo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
