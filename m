From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: 1.0.114 -> 1.0.118
Date: Wed, 02 Dec 2026 04:14:54 +0000
Message-ID: <596417.patch.5de5bdcb8942@nixpkgs.nixlore.dev>
In-Reply-To: <596417@nixpkgs.nixlore.dev>
References: <596417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596417/commits/5de5bdcb8942ba3dd4624cb90e9b40b86e0f72a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index f9841cf29f92..28d41e4a712a 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -23,15 +23,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "1.0.114";
+  version = "1.0.118";
 
   src = fetchurl {
     url = "https://github.com/github/copilot-cli/releases/download/v${finalAttrs.version}/github-copilot-${finalAttrs.version}-${platform}.tgz";
     hash =
       {
-        "aarch64-darwin" = "sha256-81fsZnnwXhLiOMmeuREvNCk612Jb7cKn55EiyHmIh7s=";
-        "x86_64-linux" = "sha256-6Wh1FfbbI8BeVAP74ff1KD36WPdyQLthrJNb7TnzFyc=";
-        "aarch64-linux" = "sha256-bsIYbHvNPaNHWIxm6+ypIblWi4BLssnISWRHCewzU2w=";
+        "aarch64-darwin" = "sha256-v0VU2zATypRWxM7crTGxNqrrjAru/fSCwIa9N+me7mw=";
+        "x86_64-linux" = "sha256-TqLH8pkRS28bRJ2wwmSX8CjJFBgNYAz4SrtQZf1uJZo=";
+        "aarch64-linux" = "sha256-giX1LTz1R45EAT+X9nkVUFEFNgM6/NB65B+YNlbuFeM=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
