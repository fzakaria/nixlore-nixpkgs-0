From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: 1.32.5 -> 1.32.6
Date: Fri, 06 Nov 2026 07:07:28 +0000
Message-ID: <583891.patch.dde1bd041657@nixpkgs.nixlore.dev>
In-Reply-To: <583891@nixpkgs.nixlore.dev>
References: <583891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583891/commits/dde1bd041657152805b7b02d391a84304aeff503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-powerline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
index 7550e9fb1305..e71d1a38cad8 100644
--- a/pkgs/by-name/cl/claude-powerline/package.nix
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-powerline";
-  version = "1.32.5";
+  version = "1.32.6";
 
   src = fetchFromGitHub {
     owner = "Owloops";
     repo = "claude-powerline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-da+FcowLiqcHHIvzjjh9TuIoWY0LIVACVc94+J7sp3o=";
+    hash = "sha256-Ap9v1RUYUppLY2H7A/C7mPS+KxpBnaz/xesojxWCRgU=";
   };
 
   npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";
