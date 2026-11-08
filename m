From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.smartir: 1.18.1 -> 1.18.2
Date: Sun, 08 Nov 2026 18:41:33 +0000
Message-ID: <585041.patch.6a341725a6b8@nixpkgs.nixlore.dev>
In-Reply-To: <585041@nixpkgs.nixlore.dev>
References: <585041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585041/commits/6a341725a6b8812274faa1d0c8b68b94188c3486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/smartir/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/smartir/package.nix b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
index aaf49af5264d..4f1cfa074654 100644
--- a/pkgs/servers/home-assistant/custom-components/smartir/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "smartHomeHub";
   domain = "smartir";
-  version = "1.18.1";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "smartHomeHub";
     repo = "SmartIR";
     tag = finalAttrs.version;
-    hash = "sha256-gi5xlBOY6ek5roQKNqL7I0jrmJNPrxHHwEqOB/n2Itk=";
+    hash = "sha256-eBoaP+WWLdBBQiBNJnopJIMhUrEYqEitVEFvgSQxbYg=";
   };
 
   dependencies = [
