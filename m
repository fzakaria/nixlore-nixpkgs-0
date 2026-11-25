From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.11.06-a0c2df8 -> 2026.11.23-53c2b03
Date: Wed, 25 Nov 2026 10:09:55 +0000
Message-ID: <592969.patch.6bac3522ef6d@nixpkgs.nixlore.dev>
In-Reply-To: <592969@nixpkgs.nixlore.dev>
References: <592969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592969/commits/6bac3522ef6d11ac359f18e1fd0e04fe2a07ccdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index 66cff4a00bf5..a76e248a859e 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.11.06-a0c2df8";
+  version = "2026.11.23-53c2b03";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jmRo5dcAbWushV7b23AScnYU3Kca53HXAHi0iIC9jIQ=";
+    hash = "sha256-OokwB0L4BoCo3tGX/7KBU7fSgVIsk61+JSSE8JSk7Xc=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
