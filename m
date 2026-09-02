From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.homewhiz: 0.5.25 -> 0.5.27
Date: Wed, 02 Sep 2026 08:37:48 +0000
Message-ID: <559049.patch.b8790deee6f4@nixpkgs.nixlore.dev>
In-Reply-To: <559049@nixpkgs.nixlore.dev>
References: <559049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559049/commits/b8790deee6f4576527c1eefa416d6c6494e7cf51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/homewhiz/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
index 0aeebda6f21b..f1b3a0f30366 100644
--- a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "home-assistant-HomeWhiz";
   domain = "homewhiz";
-  version = "0.5.25";
+  version = "0.5.27";
 
   src = fetchFromGitHub {
     owner = "home-assistant-HomeWhiz";
     repo = "home-assistant-HomeWhiz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rqjP09J1YPH2gSwFvgZBGGjRMwzcpjx83iCqDepbDY8=";
+    hash = "sha256-r8+1y6QruTdRr0XLy2jqD46VomvnkLwFoXp69d+lyzk=";
   };
 
   dependencies = [
