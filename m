From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: 1.32.6 -> 1.34.0
Date: Wed, 18 Nov 2026 07:15:45 +0000
Message-ID: <589783.patch.84e1d4d87f40@nixpkgs.nixlore.dev>
In-Reply-To: <589783@nixpkgs.nixlore.dev>
References: <589783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589783/commits/84e1d4d87f402e44d413bd758aa1e6c4c3bd73b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-powerline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
index e71d1a38cad8..18a4201760d3 100644
--- a/pkgs/by-name/cl/claude-powerline/package.nix
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-powerline";
-  version = "1.32.6";
+  version = "1.34.0";
 
   src = fetchFromGitHub {
     owner = "Owloops";
     repo = "claude-powerline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ap9v1RUYUppLY2H7A/C7mPS+KxpBnaz/xesojxWCRgU=";
+    hash = "sha256-KpDqob7RONJHHIS9q2pFAVCkO84XXPi+40P3WrNRHdA=";
   };
 
-  npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";
+  npmDepsHash = "sha256-8j8h3Z+drIWzEKyCO4Bkyy07YulyBQcEPA75BIynjYc=";
 
   __structuredAttrs = true;
 
