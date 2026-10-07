From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] home-assistant-custom-components.simple_pid_controller: 1.6.1 -> 1.6.2
Date: Wed, 07 Oct 2026 16:30:46 +0000
Message-ID: <571402.patch.782d1b87a82c@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/782d1b87a82cb7a22ec5e7017dec8f78371621ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bvweerd/simple_pid_controller/releases/tag/v1.6.2
---
 .../custom-components/simple_pid_controller/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
index 6169e738f171..5a9678baed4d 100644
--- a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "bvweerd";
   domain = "simple_pid_controller";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "bvweerd";
     repo = "simple_pid_controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vn74nhT5hHZ2U+XKx/Ejkdja2r0AR6Z7HUtaKozDrd4=";
+    hash = "sha256-sQyQbcPS8sf5qKURJMk8cOpPKPmfXEWlCT6PTHt+ODM=";
   };
 
   dependencies = [ simple-pid ];
