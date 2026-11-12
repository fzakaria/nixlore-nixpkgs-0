From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnlfmt: 0.3.2 -> 0.4.0
Date: Thu, 12 Nov 2026 03:58:52 +0000
Message-ID: <587013.patch.b42b9fee07a1@nixpkgs.nixlore.dev>
In-Reply-To: <587013@nixpkgs.nixlore.dev>
References: <587013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587013/commits/b42b9fee07a15b224e107b15c80080427b841f98
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnlfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fnlfmt/package.nix b/pkgs/by-name/fn/fnlfmt/package.nix
index ae105f5136e9..e434e72c4d02 100644
--- a/pkgs/by-name/fn/fnlfmt/package.nix
+++ b/pkgs/by-name/fn/fnlfmt/package.nix
@@ -12,13 +12,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fnlfmt";
-  version = "0.3.2";
+  version = "0.4.0";
 
   src = fetchFromSourcehut {
     owner = "~technomancy";
     repo = "fnlfmt";
     tag = finalAttrs.version;
-    hash = "sha256-wbeWAv4xhxh7M6tRd9qpgBRtg1/fqg0AUPvh2M5f60Q=";
+    hash = "sha256-8ZDT7CVWWKaFclU4yCgT9JUR+jCwMrA+6F11os65JHQ=";
   };
 
   nativeBuildInputs = [ luaPackages.fennel ];
