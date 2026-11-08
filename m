From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardwire: use system sqlite
Date: Sun, 08 Nov 2026 22:42:09 +0000
Message-ID: <585159.patch.7c4b7fcb5990@nixpkgs.nixlore.dev>
In-Reply-To: <585159@nixpkgs.nixlore.dev>
References: <585159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585159/commits/7c4b7fcb59902f63e2bf5f00652bbab541b72990
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardwire/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
index 7c0ae255f676..65ba3f1642e5 100644
--- a/pkgs/by-name/ca/cardwire/package.nix
+++ b/pkgs/by-name/ca/cardwire/package.nix
@@ -17,6 +17,7 @@
   installShellFiles,
   libxcb,
   libglvnd,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libxcb
+    sqlite
     udev
   ];
 
