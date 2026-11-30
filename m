From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.simple_pid_controller: 1.6.3 -> 1.7.0
Date: Mon, 30 Nov 2026 03:56:54 +0000
Message-ID: <595359.patch.e5cbd902307e@nixpkgs.nixlore.dev>
In-Reply-To: <595359@nixpkgs.nixlore.dev>
References: <595359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595359/commits/e5cbd902307ee792eb2c73746c4100ec49eacff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/simple_pid_controller/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
index dd9553419784..7f8556c3cd81 100644
--- a/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/simple_pid_controller/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "bvweerd";
   domain = "simple_pid_controller";
-  version = "1.6.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "bvweerd";
     repo = "simple_pid_controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3rICbluEPuKrpsUpaQV90o4kHwRjQR4bSojdLhWF30=";
+    hash = "sha256-3zD8jNtGp7Jt5q7C2ZWN1ythx/Hdm1TXi2jJm7Zopmw=";
   };
 
   dependencies = [ simple-pid ];
