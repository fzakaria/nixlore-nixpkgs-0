From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] home-assistant-custom-components.tuya_local: 2026.9.2-rel -> 2026.10.0
Date: Fri, 23 Oct 2026 20:24:37 +0000
Message-ID: <578029.patch.bfd506d81100@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/bfd506d811000c243b03dc4ae73b738a9bae0fdf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/make-all/tuya-local/compare/2026.9.2-rel...2026.10.0

Changelog: https://github.com/make-all/tuya-local/releases/tag/2026.10.0
---
 .../home-assistant/custom-components/tuya_local/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix b/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
index bc1eb6011717..54f240f618f9 100644
--- a/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "make-all";
   domain = "tuya_local";
-  version = "2026.9.2-rel";
+  version = "2026.10.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "tuya-local";
     tag = version;
-    hash = "sha256-x0cMuTjXAujHj+fVeuwjvEfFPgK8Nx2Z59Axb2C5lig=";
+    hash = "sha256-cX7DHuAs+Xi9mjuSW0cfnAHa+x5ulp3sXx93Ek3BNYM=";
   };
 
   dependencies = [
