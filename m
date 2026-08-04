From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.cover_time_based: 4.9.0 -> 4.10.0
Date: Tue, 04 Aug 2026 01:01:02 +0000
Message-ID: <548992.patch.28fd0a99a696@nixpkgs.nixlore.dev>
In-Reply-To: <548992@nixpkgs.nixlore.dev>
References: <548992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548992/commits/28fd0a99a696093cb8841bc0500a0559d9948f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/cover_time_based/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
index 76184bec4b0c..d0f1cc353b61 100644
--- a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Sese-Schneider";
   domain = "cover_time_based";
-  version = "4.9.0";
+  version = "4.10.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-cover-time-based";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NVws0FAB88PfgyfrCymyeHVSMzBc/KyILmVOyUQ8T7g=";
+    hash = "sha256-FF4adRPojKOaA8SkWvFtz5Qem/rmz+5ZTAoT+o60aPg=";
   };
 
   nativeCheckInputs = [
