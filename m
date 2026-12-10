From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] uv: 0.13.10 -> 0.13.13
Date: Thu, 10 Dec 2026 17:36:31 +0000
Message-ID: <600436.patch.0ec1db546272@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/0ec1db546272af399e765348e26d02ec42047ade
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index ddde281acba4..5c4b4355ea38 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -22,17 +22,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uv";
-  version = "0.13.10";
+  version = "0.13.13";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-PPYR8hJ2qu6Nx+v1sx+dWb0GjafgSzEHBqsZ60FgnC8=";
+    hash = "sha256-wxyuVg9BnR1qBpZgWU+MPhLgElFRDcVXz+etXde6mP8=";
   };
 
-  cargoHash = "sha256-gPfVo5e0UAHH9xPEdmHSmZOFfFPKQG3MNc/ZoPwuWEI=";
+  cargoHash = "sha256-L69h9+Sb0mDMWPnTwE5C2+cT6hznmZr/z82g2Hu3RX0=";
 
   buildInputs = [
     aws-lc
