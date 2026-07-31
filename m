From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_luftdaten: 2.4.0 -> 2.5.1
Date: Fri, 31 Jul 2026 22:42:33 +0000
Message-ID: <547919.patch.3800e94280a6@nixpkgs.nixlore.dev>
In-Reply-To: <547919@nixpkgs.nixlore.dev>
References: <547919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547919/commits/3800e94280a6b0883f8e4909ab0d9c7c796cbde9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/local_luftdaten/package.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix b/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
index 62031f8dcbce..ad6f5b3939f7 100644
--- a/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "lichtteil";
   domain = "local_luftdaten";
-  version = "2.4.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "lichtteil";
     repo = "local_luftdaten";
     tag = version;
-    hash = "sha256-K8sQ/xm9aoJ6EBF9H9Y87m7a0OZN4y6T3DFZcSpPYOI=";
+    hash = "sha256-VVMTZjxcfq/nAh4FhlDlkmLV45M9y5fkWa5s68Qd8oI=";
   };
 
   meta = {
