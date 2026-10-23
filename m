From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] home-assistant-custom-components.localtuya: 2026.7.0 -> 2026.10.0
Date: Fri, 23 Oct 2026 20:24:30 +0000
Message-ID: <578029.patch.94d70461b0eb@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/94d70461b0eb42fde7d3d0dde616784298057ebf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xZetsubou/hass-localtuya/compare/2026.7.0...2026.10.0

Changelog: https://github.com/xZetsubou/hass-localtuya/releases/tag/2026.10.0
---
 .../home-assistant/custom-components/localtuya/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localtuya/package.nix b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
index 61e94e68b5b7..d8742e80d165 100644
--- a/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "xZetsubou";
   domain = "localtuya";
-  version = "2026.7.0";
+  version = "2026.10.0";
 
   src = fetchFromGitHub {
     owner = "xZetsubou";
     repo = "hass-localtuya";
     tag = version;
-    hash = "sha256-gJk5AWNIk0d8Xdamk3VM7huxszN+QsQjo75bs2jZeM8=";
+    hash = "sha256-sHbfWwkWGIqx0NMku+jLHsZGuyXoyG8Rj1slw12crDs=";
   };
 
   meta = {
