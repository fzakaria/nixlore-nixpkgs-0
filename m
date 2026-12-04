From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: 0.30.14 -> 0.30.14-1
Date: Fri, 04 Dec 2026 10:42:25 +0000
Message-ID: <597456.patch.63cc7c12a371@nixpkgs.nixlore.dev>
In-Reply-To: <597456@nixpkgs.nixlore.dev>
References: <597456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597456/commits/63cc7c12a3712ffc761abaedef5935ae9b52c99d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klayout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index 7346bcbe82f7..4472232a2b36 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "klayout";
-  version = "0.30.14";
+  version = "0.30.14-1";
 
   src = fetchFromGitHub {
     owner = "KLayout";
     repo = "klayout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PNRVLl93aClju06fROow5mVvQuRddoj4uqbY0fWKv7I=";
+    hash = "sha256-rxr6l6z1L9qqxMeeB2PDzNUBOowM0wqQIqvDbByEx24=";
   };
 
   __structuredAttrs = true;
