From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: fix tty selection
Date: Thu, 10 Dec 2026 21:03:41 +0000
Message-ID: <600496.patch.998babe27548@nixpkgs.nixlore.dev>
In-Reply-To: <600496@nixpkgs.nixlore.dev>
References: <600496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600496/commits/998babe27548fd7be75f6d238e3115fc29a95d23
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index c2cecc1d239c..aebd26c23da5 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -207,7 +207,7 @@ in
 
         # Set this here instead of 'defaultConfig' so users get eval
         # errors when they change it.
-        ly.settings.tty = 1;
+        ly.settings.x_vt = 1;
       };
 
       xserver = {
