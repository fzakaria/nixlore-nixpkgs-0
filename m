From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.scheduler: 3.3.8 -> 3.3.9
Date: Thu, 05 Nov 2026 01:46:44 +0000
Message-ID: <583422.patch.9edcd46f805b@nixpkgs.nixlore.dev>
In-Reply-To: <583422@nixpkgs.nixlore.dev>
References: <583422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583422/commits/9edcd46f805b705731f1d315047ff79bc9bf8cf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/scheduler/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
index 4994b5586f8e..770b727b0339 100644
--- a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "nielsfaber";
   domain = "scheduler";
-  version = "3.3.8";
+  version = "3.3.9";
 
   src = fetchFromGitHub {
     owner = "nielsfaber";
     repo = "scheduler-component";
     tag = "v${version}";
-    hash = "sha256-QN7rkNuj9IBbV2ths7ZdL/EkXFJUpjNbgJNUnAHjLBA=";
+    hash = "sha256-F7bjbmr9EiMDWJbAo9/ySt2i8U2hXtMaTaithDWzxlw=";
   };
 
   dontBuild = true;
