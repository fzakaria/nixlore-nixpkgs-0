From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apparmor: fix short path literals
Date: Tue, 24 Mar 2026 22:06:35 +0000
Message-ID: <503176.patch.4a1cb93b5f22@nixpkgs.nixlore.dev>
In-Reply-To: <503176@nixpkgs.nixlore.dev>
References: <503176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503176/commits/4a1cb93b5f22428ebb6ae3f337e9e26acd98c6da
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/apparmor.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index d446bb37a722..12e634c5e2d9 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -25,8 +25,8 @@ in
       "apparmor"
       "profiles"
     ] "Please use the new option: `security.apparmor.policies'.")
-    apparmor/includes.nix
-    apparmor/profiles.nix
+    ./apparmor/includes.nix
+    ./apparmor/profiles.nix
   ];
 
   options = {
