From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.112.0 -> 0.114.0
Date: Fri, 04 Dec 2026 17:59:17 +0000
Message-ID: <597594.patch.80a097c6a37a@nixpkgs.nixlore.dev>
In-Reply-To: <597594@nixpkgs.nixlore.dev>
References: <597594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597594/commits/80a097c6a37a1102df9b22733976ca5cc3bf10c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 1d7a6a48b2f2..3064c4eb3ada 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.112.0";
+  version = "0.114.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S/toP7bPWY0UraUWvMpZnmQzDavxmCOcHq4tPbIDS6w=";
+    hash = "sha256-gMtn6suSamoMGsqBwd1QykDgrPC7AfIuyvnDbw6tg4g=";
   };
 
-  npmDepsHash = "sha256-PqIPHB0bjrqxJsCMecs0/s1Z5ML5N/S0yLE2eaK5i6E=";
+  npmDepsHash = "sha256-GF8Mdi3uiepDTx7d2hDp6+tpBDckgRGI2/SdTDXuGoQ=";
 
   nativeBuildInputs = [ makeWrapper ];
 
