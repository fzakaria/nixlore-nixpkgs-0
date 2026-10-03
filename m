From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.84.0 -> 0.88.0
Date: Sat, 03 Oct 2026 16:24:32 +0000
Message-ID: <569888.patch.9376e5559bd1@nixpkgs.nixlore.dev>
In-Reply-To: <569888@nixpkgs.nixlore.dev>
References: <569888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569888/commits/9376e5559bd1b4d7e9be2ca5e2b93f15bf6dc822
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agentclientprotocol/claude-agent-acp/releases/tag/v0.88.0
---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 8ce6f19316d1..82dd71f36816 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.84.0";
+  version = "0.88.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9BbbkvdhWejAfCFvyRnFVMWKcpQ6lWOOBj+KI31ypww=";
+    hash = "sha256-xLS5aCBOwFEaQgPiRhdUWV7rQFa7H0DQ1vFYtqZRERU=";
   };
 
-  npmDepsHash = "sha256-GQJy5ey+B/ehKqH6M5ts1yuCcpW/dibB+SVyzLhNCHs=";
+  npmDepsHash = "sha256-4rJRg46lpT5ts4JRQEd7FsyA6OUO5zAU41Ctnv9CjZ4=";
 
   nativeBuildInputs = [ makeWrapper ];
 
