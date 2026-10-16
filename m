From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/37] home-assistant-custom-components.opendisplay: 3.0.2 -> 3.1.0
Date: Fri, 16 Oct 2026 21:02:08 +0000
Message-ID: <574983.patch.aaeddc70f955@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/aaeddc70f955300d3156486ceab1da8915bf3dd0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/Home_Assistant_Integration/compare/3.0.2...3.1.0

Changelog: https://github.com/OpenDisplay/Home_Assistant_Integration/blob/3.1.0/CHANGELOG.md
---
 .../home-assistant/custom-components/opendisplay/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
index 8c936bff4f2e..a1aa87fb1174 100644
--- a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
@@ -28,13 +28,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "OpenDisplay";
   domain = "opendisplay";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "Home_Assistant_Integration";
     tag = finalAttrs.version;
-    hash = "sha256-m76Ie6yBs5evTZ4Myp+YvFzbWnAOBUREoy2R0cKlwuw=";
+    hash = "sha256-hAOjCXObYkvoJ/HQLBoWjOwyHHtpJPFCrTyzfn57Hgo=";
   };
 
   dependencies = [
