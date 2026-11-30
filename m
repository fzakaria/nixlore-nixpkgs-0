From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.13.9 -> 0.13.10
Date: Mon, 30 Nov 2026 10:39:06 +0000
Message-ID: <595503.patch.ac903f05f4d2@nixpkgs.nixlore.dev>
In-Reply-To: <595503@nixpkgs.nixlore.dev>
References: <595503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595503/commits/ac903f05f4d20d08a5ecb3b437935280fcc93b83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89a50296d530ddabc297cfdc38350f03dd32ca1e)
---
 pkgs/by-name/uv/uv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 86a9cd7b6293..ddde281acba4 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -22,17 +22,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uv";
-  version = "0.13.9";
+  version = "0.13.10";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-D+NUKgwVCfsc8t4egZ7Tq8pjqHm0vYlJbqnH7D1I0ZU=";
+    hash = "sha256-PPYR8hJ2qu6Nx+v1sx+dWb0GjafgSzEHBqsZ60FgnC8=";
   };
 
-  cargoHash = "sha256-nmUByTBYI4dzj+ohszZ3x8jOb5yacMInAPnP5Fn2zOA=";
+  cargoHash = "sha256-gPfVo5e0UAHH9xPEdmHSmZOFfFPKQG3MNc/ZoPwuWEI=";
 
   buildInputs = [
     aws-lc
