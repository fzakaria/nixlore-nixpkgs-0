From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests/plasma6: use plasma-login-manager
Date: Tue, 13 Jan 2026 19:55:43 +0000
Message-ID: <479797.patch.9a48adcbc42c@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797/commits/9a48adcbc42ce699858e45cde4e40c4ff811b524
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/plasma6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/plasma6.nix b/nixos/tests/plasma6.nix
index 7e74f3219eaa..330dea78edcf 100644
--- a/nixos/tests/plasma6.nix
+++ b/nixos/tests/plasma6.nix
@@ -12,7 +12,7 @@
     {
       imports = [ ./common/user-account.nix ];
       services.xserver.enable = true;
-      services.displayManager.sddm.enable = true;
+      services.displayManager.plasma-login-manager.enable = true;
       # FIXME: this should be testing Wayland
       services.displayManager.defaultSession = "plasmax11";
       services.desktopManager.plasma6.enable = true;
