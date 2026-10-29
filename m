From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katex: 0.19.0 -> 0.19.1
Date: Thu, 29 Oct 2026 04:19:06 +0000
Message-ID: <580379.patch.926ea53d9271@nixpkgs.nixlore.dev>
In-Reply-To: <580379@nixpkgs.nixlore.dev>
References: <580379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580379/commits/926ea53d9271eb51a02c9d5c7ce45d600bf3cf39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index aad63c919471..f0696d325880 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "katex";
-  version = "0.19.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "katex";
     repo = "katex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3ymbUOq7rGXbUG5qE5FXwm2erxAF7eHusND6kKNtfpY=";
+    hash = "sha256-Pp+2YTmIZX39Qiu0bLKAxhFiybnwkHP5qJMACISg6tA=";
   };
 
   pnpmDeps = fetchPnpmDeps {
