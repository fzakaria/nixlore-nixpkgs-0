From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.11.23-53c2b03 -> 2026.12.10-0b6a56f
Date: Thu, 10 Dec 2026 04:48:22 +0000
Message-ID: <600161.patch.088f3e386c74@nixpkgs.nixlore.dev>
In-Reply-To: <600161@nixpkgs.nixlore.dev>
References: <600161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600161/commits/088f3e386c741d97afcf9d8f9d5f01aef677318d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index a76e248a859e..6a034ccea704 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.11.23-53c2b03";
+  version = "2026.12.10-0b6a56f";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OokwB0L4BoCo3tGX/7KBU7fSgVIsk61+JSSE8JSk7Xc=";
+    hash = "sha256-VXxedh489YEXGoRXmeng8EiXlc8k67veu9w5hlKj/w4=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
