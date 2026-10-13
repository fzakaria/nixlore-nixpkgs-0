From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: 1.32.1 -> 1.32.3
Date: Tue, 13 Oct 2026 17:13:38 +0000
Message-ID: <573692.patch.4b54d09a262d@nixpkgs.nixlore.dev>
In-Reply-To: <573692@nixpkgs.nixlore.dev>
References: <573692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573692/commits/4b54d09a262d997d9c5b9798cc262db9027704fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-powerline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
index cbd187d1b519..8f52b4f48b6f 100644
--- a/pkgs/by-name/cl/claude-powerline/package.nix
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-powerline";
-  version = "1.32.1";
+  version = "1.32.3";
 
   src = fetchFromGitHub {
     owner = "Owloops";
     repo = "claude-powerline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PBlqi48219NuicdWDaYVdqBxc3kwcTfk89WMCRM1Gew=";
+    hash = "sha256-f1+jwO/OBd0jzm0dflt8U1WfjSo0SOE+BgpvLm+792g=";
   };
 
   npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";
