From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nushellPlugins.hcl: 0.116.1 -> 0.117.0
Date: Tue, 10 Nov 2026 14:31:55 +0000
Message-ID: <586153.patch.c7ec46aceae8@nixpkgs.nixlore.dev>
In-Reply-To: <586153@nixpkgs.nixlore.dev>
References: <586153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586153/commits/c7ec46aceae8151614c7df8929c499c3fe977d69
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/hcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
index ada125020c7d..75f9898dfc2c 100644
--- a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_hcl";
-  version = "0.116.1";
+  version = "0.117.0";
 
   src = fetchFromGitHub {
     owner = "Yethal";
     repo = "nu_plugin_hcl";
     tag = finalAttrs.version;
-    hash = "sha256-fnK3PgL7KwPEIV+bmflq79dto9bJR4jcLDTjlnRkIO0=";
+    hash = "sha256-GX/wb2myIncsMaxY4AukcIcSgBzz4AdsVRUEUe6sTsk=";
   };
 
-  cargoHash = "sha256-FU4dtyiAtqsWj/Kp0OHSrm/ZUk988lkDbx1uYpMIjZE=";
+  cargoHash = "sha256-rEBIwDFjUQgYM8atITb5Rf0ttXHpY4Yfqjj7DfKK27A=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
