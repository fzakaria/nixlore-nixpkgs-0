From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: 1.32.3 -> 1.32.5
Date: Sun, 25 Oct 2026 09:45:24 +0000
Message-ID: <578718.patch.87e2dd93159e@nixpkgs.nixlore.dev>
In-Reply-To: <578718@nixpkgs.nixlore.dev>
References: <578718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578718/commits/87e2dd93159e1c2db6c2068a952021b1a30dfc95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-powerline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
index 8f52b4f48b6f..7550e9fb1305 100644
--- a/pkgs/by-name/cl/claude-powerline/package.nix
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-powerline";
-  version = "1.32.3";
+  version = "1.32.5";
 
   src = fetchFromGitHub {
     owner = "Owloops";
     repo = "claude-powerline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f1+jwO/OBd0jzm0dflt8U1WfjSo0SOE+BgpvLm+792g=";
+    hash = "sha256-da+FcowLiqcHHIvzjjh9TuIoWY0LIVACVc94+J7sp3o=";
   };
 
   npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";
