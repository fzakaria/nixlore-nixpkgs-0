From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] earbuds: 0.1.9-unstable-2024-06-28 -> 0.2.0 (fix: from rev to tag)
Date: Mon, 22 Dec 2025 08:25:33 +0000
Message-ID: <473215.patch.9e6f71856a18@nixpkgs.nixlore.dev>
In-Reply-To: <473215@nixpkgs.nixlore.dev>
References: <473215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473215/commits/9e6f71856a188907489c6ebc4c466b70d619a138
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ea/earbuds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
index 00f3d24d53ca..f20276111272 100644
--- a/pkgs/by-name/ea/earbuds/package.nix
+++ b/pkgs/by-name/ea/earbuds/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "JojiiOfficial";
     repo = "LiveBudsCli";
-    rev = "ba71146858bc9bcf2574d380327a8b3828916b04";
+    rev = "v0.2.0";
     hash = "sha256-x0PXOWj77VgJDPY4j+1PRg0M7+vIYSk+6yfj8s0UKx8=";
   };
 
