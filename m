From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: 0.7.9_20251203 -> 0.7.9_20260223
Date: Mon, 19 Jan 2026 05:39:45 +0000
Message-ID: <481538.patch.02e541f3c9b7@nixpkgs.nixlore.dev>
In-Reply-To: <481538@nixpkgs.nixlore.dev>
References: <481538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481538/commits/02e541f3c9b7a02153498cffbb2123e3d961bb59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 54cdecf7fcf1..7070af1931be 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gforth";
-  version = "0.7.9_20251203";
+  version = "0.7.9_20260223";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
     rev = finalAttrs.version;
-    hash = "sha256-d1LU6FGnGOzL5Tdl0VLkYzHH+pUevGNCNwIqudS8emg=";
+    hash = "sha256-ISMT27XkC/OE98RUgCYgq864WWogjdxHlj4GpQrlNtA=";
   };
 
   patches = [ ./use-nproc-instead-of-fhs.patch ];
