From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.114.0 -> 0.115.1
Date: Sat, 05 Dec 2026 20:21:33 +0000
Message-ID: <598091.patch.7ffe4f10a27f@nixpkgs.nixlore.dev>
In-Reply-To: <598091@nixpkgs.nixlore.dev>
References: <598091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598091/commits/7ffe4f10a27f5abd17040f5921416a434194a4a5
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agentclientprotocol/claude-agent-acp/blob/main/CHANGELOG.md#01151-2026-12-07
---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 3064c4eb3ada..4ebc3f0de51a 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.114.0";
+  version = "0.115.1";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gMtn6suSamoMGsqBwd1QykDgrPC7AfIuyvnDbw6tg4g=";
+    hash = "sha256-1ILJLe0GQzOBKXhsKDJolNMDRHbIVTuBpxYiSR5HZNI=";
   };
 
-  npmDepsHash = "sha256-GF8Mdi3uiepDTx7d2hDp6+tpBDckgRGI2/SdTDXuGoQ=";
+  npmDepsHash = "sha256-VhZI3tqox/AVdMPzfIhjzYYugabvjOaF08sbXHwOkrw=";
 
   nativeBuildInputs = [ makeWrapper ];
 
