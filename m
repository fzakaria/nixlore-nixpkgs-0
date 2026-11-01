From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.10.19-627da25 -> 2026.10.26-aa6d5e6
Date: Sun, 01 Nov 2026 20:27:38 +0000
Message-ID: <581918.patch.43033c9eebd2@nixpkgs.nixlore.dev>
In-Reply-To: <581918@nixpkgs.nixlore.dev>
References: <581918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581918/commits/43033c9eebd275c2958909a81138e4e5c9fd6783
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index 80678d5169c7..959941e23be2 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.10.19-627da25";
+  version = "2026.10.26-aa6d5e6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sFYvUOSfu0vCH/BvVX5zmHW2SXiaqmPKOIsiGEL2ruw=";
+    hash = "sha256-VCmPju7jNEILe20RMsEVn5W6Y6iKNLQNLV2pO4eHt8I=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
