From: "wjtje" <git@wjt.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/display-managers: Enabled strictDeps for account-service-util
Date: Sat, 21 Nov 2026 17:46:59 +0000
Message-ID: <591388.patch.a2bb88eba9d8@nixpkgs.nixlore.dev>
In-Reply-To: <591388@nixpkgs.nixlore.dev>
References: <591388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591388/commits/a2bb88eba9d84e7c22f81db7c1a659a67553e96c
X-GitHub-Login: wjtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling the wrong dependencies would be linked
---
 .../services/x11/display-managers/account-service-util.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/account-service-util.nix b/nixos/modules/services/x11/display-managers/account-service-util.nix
index 697d5b9e940d..c6396e66a7f9 100644
--- a/nixos/modules/services/x11/display-managers/account-service-util.nix
+++ b/nixos/modules/services/x11/display-managers/account-service-util.nix
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication {
 
   dontUnpack = true;
 
-  strictDeps = false;
+  strictDeps = true;
 
   nativeBuildInputs = [
     wrapGAppsNoGuiHook
