From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: use system aws-lc
Date: Thu, 29 Oct 2026 16:06:37 +0000
Message-ID: <580571.patch.1609ea373ec8@nixpkgs.nixlore.dev>
In-Reply-To: <580571@nixpkgs.nixlore.dev>
References: <580571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580571/commits/1609ea373ec8799c7d2c3cd18c697dc18b9cccee
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 157d08cee363..be43e8092833 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -11,6 +11,7 @@
   makeBinaryWrapper,
   versionCheckHook,
   librusty_v8 ? callPackage ./rusty-v8 { },
+  aws-lc,
   libffi,
   sqlite,
   pkg-config,
@@ -71,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libffi
     sqlite
     zstd
+    aws-lc
   ];
 
   nativeBuildInputs = [
