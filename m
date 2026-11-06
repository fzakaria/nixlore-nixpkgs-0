From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.anker_solix_official: 1.5.0 -> 1.5.1
Date: Fri, 06 Nov 2026 00:00:57 +0000
Message-ID: <583823.patch.7204151f5166@nixpkgs.nixlore.dev>
In-Reply-To: <583823@nixpkgs.nixlore.dev>
References: <583823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583823/commits/7204151f5166ab50564162db88f1294be2019fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/anker_solix_official/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
index 9162dafc5808..d2459f076145 100644
--- a/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "anker-charging";
   domain = "anker_solix_official";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "anker-charging";
     repo = "ha-anker-solix-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zYjC4z+IMUgOfwmpWAqmmUyMDeS9IqchNAtg4EPo1wQ=";
+    hash = "sha256-nhrf1BC3zOOQ91n5hwhQKX3dF08Aub28aAUIAsCZcR0=";
   };
 
   dependencies = [
