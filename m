From: =?utf-8?q?=C3=81lvaro_Salcedo_Garc=C3=ADa?= <alvaro@alvr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grimmory: update StateDirectory value
Date: Thu, 09 Jul 2026 18:24:48 +0000
Message-ID: <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
In-Reply-To: <540077@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077/commits/7f63c4adb539d7f8211cd39243abf705ad5a165e
X-GitHub-Login: alvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Boris Bera <dotboris@users.noreply.github.com>
---
 nixos/modules/services/web-apps/grimmory.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index e940445cc85d..f34ce4eae32b 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -242,6 +242,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         WorkingDirectory = cfg.dataDir;
+        StateDirectory = "grimmory";
         EnvironmentFile = cfg.environmentFile;
 
         Restart = "on-failure";
