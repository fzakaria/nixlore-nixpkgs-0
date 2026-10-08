From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nushellPlugins.highlight: 1.4.16+0.114.1 -> 1.4.17+0.115.1
Date: Thu, 08 Oct 2026 21:13:31 +0000
Message-ID: <571876.patch.667673af6b90@nixpkgs.nixlore.dev>
In-Reply-To: <571876@nixpkgs.nixlore.dev>
References: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876/commits/667673af6b90fd83f8644f59b381667cb99ed7e2
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/highlight/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/highlight/package.nix b/pkgs/by-name/nu/nushell/plugins/highlight/package.nix
index 8b946eb1b8d8..c363d8ec62a6 100644
--- a/pkgs/by-name/nu/nushell/plugins/highlight/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/highlight/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_highlight";
-  version = "1.4.16+0.114.1";
+  version = "1.4.17+0.115.1";
 
   src = fetchFromGitHub {
     owner = "cptpiepmatz";
     repo = "nu-plugin-highlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0nwz32ECOWzrhq0Uu+Qq4G53RX1AcjpkCdkin581ICY=";
+    hash = "sha256-8yXDP3VKIGjqKPKhQJvDlYBLyl4pplqXqFgL58q4oJg=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-bJBiCouZ4tY/Sbnrxk04MOG2sQCR876PtumjkpsK5cU=";
+  cargoHash = "sha256-56PVP1pw6cJVmfd3O3so6YmFro1jvN1R++nnanItBUQ=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
