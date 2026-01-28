From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mitsubishi: 0.4.3 -> 0.5.3
Date: Wed, 28 Jan 2026 09:54:38 +0000
Message-ID: <484673.patch.3099a81c72c1@nixpkgs.nixlore.dev>
In-Reply-To: <484673@nixpkgs.nixlore.dev>
References: <484673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484673/commits/3099a81c72c16b74342522288f223e15d709d4dc
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pymitsubishi/homeassistant-mitsubishi/compare/v0.4.3...v0.5.3
---
 .../home-assistant/custom-components/mitsubishi/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
index 1c97df2331e6..251e73faf132 100644
--- a/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
@@ -11,21 +11,19 @@
 buildHomeAssistantComponent rec {
   owner = "pymitsubishi";
   domain = "mitsubishi";
-  version = "0.4.3";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "pymitsubishi";
     repo = "homeassistant-mitsubishi";
     tag = "v${version}";
-    hash = "sha256-jhcclDealb1T84zNse2tpT3MDvDaOqhTMGrBhiUXHPc=";
+    hash = "sha256-yVj3QPH00u7WEvhK3pHKmrNx6o9ybK9LgRhq51OvjAc=";
   };
 
   dependencies = [
     pymitsubishi
   ];
 
-  doCheck = false; # TODO: remove in the next release after 0.4.0
-
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
