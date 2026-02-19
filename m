From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec: 0.2.0 -> 0.2.3
Date: Thu, 19 Feb 2026 17:15:40 +0000
Message-ID: <492182.patch.a4f85a521b0f@nixpkgs.nixlore.dev>
In-Reply-To: <492182@nixpkgs.nixlore.dev>
References: <492182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492182/commits/a4f85a521b0fb38403d4e38939cbb779f32088dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/ec/package.nix b/pkgs/by-name/ec/ec/package.nix
index 98ff0bd61e68..0d34dbb5c359 100644
--- a/pkgs/by-name/ec/ec/package.nix
+++ b/pkgs/by-name/ec/ec/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ec";
-  version = "0.2.0";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "ec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpl9Gz/DVjdplx80oQsTbH2hTS/3Y7dKZw4x52V6wJU=";
+    hash = "sha256-HeScFrWVXw1iLC3VdocoCO/zJjhghuaOaML+qjMtk+M=";
   };
 
   vendorHash = "sha256-bV5y8zKculYULkFl9J95qebLOzdTT/LuYycqMmHKZ+g=";
