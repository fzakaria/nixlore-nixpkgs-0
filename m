From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nushellPlugins.units: 0.1.8 -> 0.1.9
Date: Thu, 08 Oct 2026 21:13:33 +0000
Message-ID: <571876.patch.1bd1068986f2@nixpkgs.nixlore.dev>
In-Reply-To: <571876@nixpkgs.nixlore.dev>
References: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876/commits/1bd1068986f29ba010ade16f52b1d16decca8747
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/units/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/units/package.nix b/pkgs/by-name/nu/nushell/plugins/units/package.nix
index 5098814f5d78..34d4551213a6 100644
--- a/pkgs/by-name/nu/nushell/plugins/units/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/units/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_units";
-  version = "0.1.8";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "JosephTLyons";
     repo = "nu_plugin_units";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dPfEjK2Ws/cHfYdMwKbDL/gZp1ZMx6RRo7DWPcdrD7w=";
+    hash = "sha256-VJh1+naxVbf3Lqw73xvvzM2o4YuZxsQ68j4QhZHsaBQ=";
   };
 
-  cargoHash = "sha256-K3hzUmhEjCwhaSuC7MpZbIJGZEKoAzH+LsfK3krm5cU=";
+  cargoHash = "sha256-fqyh8FzDDL37Nud3XbVp+Tew4LT10j++WY69HTVTnx8=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
