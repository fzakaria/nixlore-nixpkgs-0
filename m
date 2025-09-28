From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auth_oidc: 0.6.2-alpha -> 0.6.3-alpha
Date: Sun, 28 Sep 2025 08:20:42 +0000
Message-ID: <446854.patch.08f535fdbc04@nixpkgs.nixlore.dev>
In-Reply-To: <446854@nixpkgs.nixlore.dev>
References: <446854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446854/commits/08f535fdbc04eff04b830c9be64362d4b8cae64b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/christiaangoossens/hass-oidc-auth/compare/v0.6.2-alpha...v0.6.3-alpha

Changelog: https://github.com/christiaangoossens/hass-oidc-auth/releases/tag/v0.6.3-alpha
---
 .../home-assistant/custom-components/auth_oidc/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
index 7d7f3f5446da..afe3f08d8307 100644
--- a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "christaangoossens";
   domain = "auth_oidc";
-  version = "0.6.2-alpha";
+  version = "0.6.3-alpha";
 
   src = fetchFromGitHub {
     owner = "christiaangoossens";
     repo = "hass-oidc-auth";
     tag = "v${version}";
-    hash = "sha256-C/Nui0frlcRLaOqsfFH72QNo756karLq/UUcvs2LgE0=";
+    hash = "sha256-+R2IIs9MixR8epVpk4QycN8PjOfRITlZ+oUbdPEk2eA=";
   };
 
   dependencies = [
