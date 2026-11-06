From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.simple_pid_controller: 1.6.2 -> 1.6.3
Date: Fri, 06 Nov 2026 20:41:50 +0000
Message-ID: <584149.patch.4e0dfef4a385@nixpkgs.nixlore.dev>
In-Reply-To: <584149@nixpkgs.nixlore.dev>
References: <584149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584149/commits/4e0dfef4a385ca3e13916b415f2985786bf218e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/simple_pid_controller/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
index 5a9678baed4d..dd9553419784 100644
--- a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "bvweerd";
   domain = "simple_pid_controller";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "bvweerd";
     repo = "simple_pid_controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sQyQbcPS8sf5qKURJMk8cOpPKPmfXEWlCT6PTHt+ODM=";
+    hash = "sha256-j3rICbluEPuKrpsUpaQV90o4kHwRjQR4bSojdLhWF30=";
   };
 
   dependencies = [ simple-pid ];
