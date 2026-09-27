From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.09.16-73cc4b0 -> 2026.09.17-e27a85c
Date: Sun, 27 Sep 2026 17:31:12 +0000
Message-ID: <567568.patch.fac6643e84d8@nixpkgs.nixlore.dev>
In-Reply-To: <567568@nixpkgs.nixlore.dev>
References: <567568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567568/commits/fac6643e84d8def1c8793967ed0364abfb9652ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index 4638ff04b437..e8d16b6dbb2f 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.09.16-73cc4b0";
+  version = "2026.09.17-e27a85c";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQMUDaHTHgwMjq1P6pMdulhADNAO78S+9WuyA7kssrg=";
+    hash = "sha256-VWPf+aM44gggRuK5Ug4p+ojvEjF6iXlYv34NFZakTBo=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
