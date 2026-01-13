From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/profiles/graphical: use plasma-login-manager
Date: Tue, 13 Jan 2026 19:55:42 +0000
Message-ID: <479797.patch.af1d598cc8bf@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797/commits/af1d598cc8bf4ce480f34d9da4a9317f38724ddb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/graphical.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index d9065d20fe51..15ea08e6caae 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -10,7 +10,7 @@
   };
 
   services = {
-    displayManager.sddm.enable = true;
+    displayManager.plasma-login-manager.enable = true;
     libinput.enable = true; # for touchpad support on many laptops
   };
 
