From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.107.0 -> 0.112.0
Date: Sun, 22 Nov 2026 20:48:46 +0000
Message-ID: <591839.patch.5217d464b95a@nixpkgs.nixlore.dev>
In-Reply-To: <591839@nixpkgs.nixlore.dev>
References: <591839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591839/commits/5217d464b95a089e43f94671a4de36c3a95c717c
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agentclientprotocol/claude-agent-acp/blob/main/CHANGELOG.md#01120-2026-11-24
---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 3c91671148a9..1d7a6a48b2f2 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.107.0";
+  version = "0.112.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-egXaj0YPZtZE0rklOwjaZljsfbHH6mwJ17mERra8ouE=";
+    hash = "sha256-S/toP7bPWY0UraUWvMpZnmQzDavxmCOcHq4tPbIDS6w=";
   };
 
-  npmDepsHash = "sha256-AgCxbBMdqXHxnU/xIDNDoklEySgL2sTpHpWYkVOLZn8=";
+  npmDepsHash = "sha256-PqIPHB0bjrqxJsCMecs0/s1Z5ML5N/S0yLE2eaK5i6E=";
 
   nativeBuildInputs = [ makeWrapper ];
 
