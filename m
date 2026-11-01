From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openplantbook: 1.6.0 -> 1.7.0
Date: Sun, 01 Nov 2026 14:25:19 +0000
Message-ID: <581780.patch.4f7c958c9328@nixpkgs.nixlore.dev>
In-Reply-To: <581780@nixpkgs.nixlore.dev>
References: <581780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581780/commits/4f7c958c9328c94c9f72cfe6fd972a5dcf4248ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/openplantbook/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
index 31b4744deaf9..32d0ac8004d0 100644
--- a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "openplantbook";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-openplantbook";
     tag = "v${version}";
-    hash = "sha256-Lk+dyrBwTqRil64fVm28bhN+q57bA5U9FpX2wFf/g8I=";
+    hash = "sha256-Z5A87rAeSWHnAb8iO2uG7NOG+vdGSC5jgVuhEP57nYk=";
   };
 
   ignoreVersionRequirement = [
