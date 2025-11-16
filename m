From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pantheon: Make it possible to exclude elementary-bluetooth-daemon
Date: Sun, 16 Nov 2025 12:31:21 +0000
Message-ID: <462218.patch.f9e4666199e9@nixpkgs.nixlore.dev>
In-Reply-To: <462218@nixpkgs.nixlore.dev>
References: <462218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462218/commits/f9e4666199e9f0b9dbfc731932c093e3030d2d2d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/pantheon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index adbda8212e8c..567441afdfce 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -207,7 +207,6 @@ in
       # Global environment
       environment.systemPackages =
         (with pkgs.pantheon; [
-          elementary-bluetooth-daemon
           elementary-session-settings
           elementary-settings-daemon
           gala
@@ -242,6 +241,7 @@ in
             elementary-shortcut-overlay
 
             # Services
+            elementary-bluetooth-daemon
             elementary-capnet-assist
             elementary-notifications
             pantheon-agent-geoclue2
