From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.dirigera_platform: 2.6.8 -> 2.7.1
Date: Wed, 18 Feb 2026 22:30:42 +0000
Message-ID: <491887.patch.584b302007e7@nixpkgs.nixlore.dev>
In-Reply-To: <491887@nixpkgs.nixlore.dev>
References: <491887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491887/commits/584b302007e7b433f6f691a4e73e0110b29b28ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sanjoyg/dirigera_platform/compare/2.6.8...2.7.1
---
 .../custom-components/dirigera_platform/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
index b5bbb966cc4b..de6f8633f7e7 100644
--- a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "sanjoyg";
   domain = "dirigera_platform";
-  version = "2.6.8";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "sanjoyg";
     repo = "dirigera_platform";
-    rev = version;
-    hash = "sha256-FNcGl6INQlVP+P3qmExWLI1ALh9ZacjJAbNKRtgM3ms=";
+    tag = version;
+    hash = "sha256-N4H07CmIEqUqv1VkLlL1f924TvZ4Cb4IuVKlRYJA9CM=";
   };
 
   postPatch = ''
