From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.6 -> 0.18.8
Date: Wed, 02 Dec 2026 05:39:49 +0000
Message-ID: <596436.patch.a823a99564a6@nixpkgs.nixlore.dev>
In-Reply-To: <596436@nixpkgs.nixlore.dev>
References: <596436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596436/commits/a823a99564a6604db6c7652cb5d19c3dbefd48ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index c1f1ee03967a..41be56538766 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.6";
+  version = "0.18.8";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-UjNOWCKSFIyO4wAxlhY8wsnc3uxpnxDvQpEzjgT/M+A=";
+    hash = "sha256-acqwp1WZ//ydZnA8tIn3e0upLsd8pkiGM2bKREUobsI=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-QVoU6z8ws9eazxqBj1Aa5oXYLB8JKdoCXy0ykRqWvMw=";
+    hash = "sha256-/sEHGim4bSlg77qUeOFAPbTjH88gncTXuMcJBABLwdM=";
   };
 
   nativeBuildInputs = [
