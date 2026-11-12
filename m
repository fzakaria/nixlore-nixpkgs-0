From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-check: 4.7.7 -> 4.7.8
Date: Thu, 12 Nov 2026 21:29:31 +0000
Message-ID: <587382.patch.af00f4bc081d@nixpkgs.nixlore.dev>
In-Reply-To: <587382@nixpkgs.nixlore.dev>
References: <587382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587382/commits/af00f4bc081d774c166245433e517f6ec3490fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-check/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index c77d77c5dfea..82410b06ceb0 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-check";
-  version = "4.7.7";
+  version = "4.7.8";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-check@${finalAttrs.version}";
-    hash = "sha256-AJZj3dDvDG2PvT8YFRS0lEbnXckdZ1XX22j1phSc2Ig=";
+    hash = "sha256-UjNOWCKSFIyO4wAxlhY8wsnc3uxpnxDvQpEzjgT/M+A=";
   };
 
   pnpmWorkspaces = [ "svelte-check..." ];
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-OdPwM+IL2h90BIJdyBzpXx+Z9NT+zKfZoFYOrTsiaP0=";
+    hash = "sha256-9mdeJk8HDpR+l4pX4l/M1ENz36KKkLNTTk1z/9tjqGA=";
   };
 
   nativeBuildInputs = [
