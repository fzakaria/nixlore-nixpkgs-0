From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] home-assistant-custom-components.frigidaire: 0.1.38 -> 0.1.43
Date: Sun, 06 Sep 2026 01:28:54 +0000
Message-ID: <560380.patch.bb1e3c3e374a@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/bb1e3c3e374a56c47a0ea7efaf7858304d09aae6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bm1549/home-assistant-frigidaire/compare/0.1.38...0.1.43
---
 .../home-assistant/custom-components/frigidaire/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
index ebd5457ec283..dfb537f4aa2a 100644
--- a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bm1549";
   domain = "frigidaire";
-  version = "0.1.38";
+  version = "0.1.43";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-frigidaire";
     tag = version;
-    hash = "sha256-9gjbAABpc0tUVW0MNSANrdPG3U1JH/x7GffrEJ6eo7A=";
+    hash = "sha256-l3ToL4UYWHY7FSCjqDU26K1MG2dPUabUpiW6KuPz75g=";
   };
 
   dependencies = [ frigidaire ];
