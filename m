From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.09.16-73cc4b0 -> 2026.09.17-975171a
Date: Sat, 26 Sep 2026 20:11:02 +0000
Message-ID: <567233.patch.ef900b961dd5@nixpkgs.nixlore.dev>
In-Reply-To: <567233@nixpkgs.nixlore.dev>
References: <567233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567233/commits/ef900b961dd5a1c2982d76fde3ae1f3043c3a360
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index 4638ff04b437..c5fbfda492ab 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.09.16-73cc4b0";
+  version = "2026.09.17-975171a";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQMUDaHTHgwMjq1P6pMdulhADNAO78S+9WuyA7kssrg=";
+    hash = "sha256-MAADlVhZ3qEMoFvefm+PykDEXgIFcWZzCnV4DoUIohE=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
