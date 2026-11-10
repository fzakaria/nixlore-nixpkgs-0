From: "Jakub Konka" <kubkon@jakubkonka.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.100.0 -> 0.103.0
Date: Tue, 10 Nov 2026 10:18:36 +0000
Message-ID: <586029.patch.58ae60aea863@nixpkgs.nixlore.dev>
In-Reply-To: <586029@nixpkgs.nixlore.dev>
References: <586029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586029/commits/58ae60aea863dc8303bdcc2bfb894eb522655ed5
X-GitHub-Login: kubkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 7c946b11ac23..468ad359f5eb 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.100.0";
+  version = "0.103.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D0CWA9x/K6b4yMT90tmYuI8UQed2ZC0FfMtPClzVrck=";
+    hash = "sha256-i1t/v2fcg+Xy383A4qzKrOHX7ZqHQUeFZ72taCFtdp0=";
   };
 
-  npmDepsHash = "sha256-7/RAN3CPe/Fw+ovL6emXH8pTJ5r2q2w8FbgwVNqWekw=";
+  npmDepsHash = "sha256-AiGY73qZIjSot8tRekqZ9PrRVZBnvJWhVdtMup+QuLM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
