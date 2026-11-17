From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.alphaess: 0.9.0b7 -> 0.9.0
Date: Tue, 17 Nov 2026 01:31:49 +0000
Message-ID: <589276.patch.61f07ffe6e76@nixpkgs.nixlore.dev>
In-Reply-To: <589276@nixpkgs.nixlore.dev>
References: <589276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589276/commits/61f07ffe6e76b51ef4254b9b347737544661d120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/alphaess/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/package.nix b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
index ec1ce29fca4e..466649c5c3c0 100644
--- a/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "CharlesGillanders";
   domain = "alphaess";
-  version = "0.9.0b7";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "CharlesGillanders";
     repo = "homeassistant-alphaESS";
     tag = "v${version}";
-    hash = "sha256-IOaWo2OVBkRB8UCvGr8V2Db5WFZOmFkCfnvoh5ZXuuI=";
+    hash = "sha256-fwf0Iiebq/CVK8XMDSKlbQDsxv7rCBjhgrSa3Ibf24M=";
   };
 
   dependencies = [
