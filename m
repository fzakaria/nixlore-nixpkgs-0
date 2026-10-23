From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] home-assistant-custom-components.luxer_one: 0.3.0 -> 0.3.1
Date: Fri, 23 Oct 2026 20:24:31 +0000
Message-ID: <578029.patch.f05a62f15f6c@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/f05a62f15f6c03deee9044f0f5c444c9bb8ea337
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tjhorner/home-assistant-luxer-one/compare/v0.3.0...v0.3.1

Changelog: https://github.com/tjhorner/home-assistant-luxer-one/releases/tag/v0.3.1
---
 .../home-assistant/custom-components/luxer_one/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
index aca36ef8e109..4e259ff23a27 100644
--- a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "tjhorner";
   domain = "luxer";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "tjhorner";
     repo = "home-assistant-luxer-one";
     tag = "v${version}";
-    hash = "sha256-bzAdroFE25L0gy1FURYF5p8BaTjzHKtmpKWweDAQH0s=";
+    hash = "sha256-cm8uNebJCml5cQCw3myi9FSYPBSxGc2Wewtn2bxZPrw=";
   };
 
   meta = {
