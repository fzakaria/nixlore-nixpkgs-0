From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lumafly: add libGL to runtimeDeps
Date: Sat, 28 Nov 2026 19:11:25 +0000
Message-ID: <594677.patch.89f14be5ddad@nixpkgs.nixlore.dev>
In-Reply-To: <594677@nixpkgs.nixlore.dev>
References: <594677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594677/commits/89f14be5ddadc965153e210f467435a8e4de0262
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumafly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index 1c05e89f50c6..d282f26257ad 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -5,6 +5,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   zlib,
+  libGL,
   icu,
   openssl,
   icoutils,
@@ -44,6 +45,7 @@ buildDotnetModule (finalAttrs: {
     zlib
     icu
     openssl
+    libGL
   ];
 
   nativeBuildInputs = [
