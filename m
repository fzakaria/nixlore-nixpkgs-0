From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efm-langserver: 0.0.55 -> 0.0.56
Date: Sun, 08 Mar 2026 02:40:35 +0000
Message-ID: <497773.patch.3ad0ea42cb6b@nixpkgs.nixlore.dev>
In-Reply-To: <497773@nixpkgs.nixlore.dev>
References: <497773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497773/commits/3ad0ea42cb6b26d7b90dd76b61cd6704b0732e4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efm-langserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ef/efm-langserver/package.nix b/pkgs/by-name/ef/efm-langserver/package.nix
index a75dcdd87f53..ab3fd6b5da79 100644
--- a/pkgs/by-name/ef/efm-langserver/package.nix
+++ b/pkgs/by-name/ef/efm-langserver/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "efm-langserver";
-  version = "0.0.55";
+  version = "0.0.56";
 
   src = fetchFromGitHub {
     owner = "mattn";
     repo = "efm-langserver";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1hqu8SeNLG66Sk8RH99gsu8dhxPb89R2s8hym6CRwbE=";
+    sha256 = "sha256-M2I5UQYCkIVfINWEVa4tOt0Dtl4sBZoHP/q0ia/Bo2Y=";
   };
 
   vendorHash = "sha256-3Rz/9p1moT3rQPY3/lka9HZ16T00+bAWCc950IBTkFE=";
