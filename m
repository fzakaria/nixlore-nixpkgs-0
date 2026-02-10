From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectl: 4.3.20.1 -> 4.3.20.2
Date: Tue, 10 Feb 2026 00:47:23 +0000
Message-ID: <488909.patch.a3943ac9a251@nixpkgs.nixlore.dev>
In-Reply-To: <488909@nixpkgs.nixlore.dev>
References: <488909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488909/commits/a3943ac9a251600d5b9ca0d2da0eaf49c8361fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
index df630fdd4d7d..8251bf100985 100644
--- a/pkgs/by-name/co/collectl/package.nix
+++ b/pkgs/by-name/co/collectl/package.nix
@@ -68,13 +68,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collectl";
-  version = "4.3.20.1";
+  version = "4.3.20.2";
 
   src = fetchFromGitHub {
     owner = "sharkcz";
     repo = "collectl";
     rev = finalAttrs.version;
-    hash = "sha256-OJGCuxWvoId1cQ5Ugiav5/T/NzddwhM+gG3s0BnYYz0=";
+    hash = "sha256-xIfimx7IbC5WHLCLPXGAhL9gkC4F+/JHDFYb0wwAK3I=";
   };
 
   strictDeps = true;
