From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/k3b: remove redundant 'manual step' docs
Date: Thu, 10 Sep 2026 17:43:31 +0000
Message-ID: <561962.patch.13be083f8f51@nixpkgs.nixlore.dev>
In-Reply-To: <561962@nixpkgs.nixlore.dev>
References: <561962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561962/commits/13be083f8f5152d9ef520c43fde9e267caa57c36
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/k3b.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index 1352c88111ec..f51327dc23cb 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -15,10 +15,7 @@
 
         Additionally to installing `k3b` enabling this will
         add `setuid` wrappers in `/run/wrappers/bin`
-        for both `cdrdao` and `cdrecord`. On first
-        run you must manually configure the path of `cdrdae` and
-        `cdrecord` to correspond to the appropriate paths under
-        `/run/wrappers/bin` in the "Setup External Programs" menu.
+        for both `cdrdao` and `cdrecord`.
       '';
     };
   };
@@ -48,6 +45,5 @@
         source = "${pkgs.cdrtools}/bin/cdrecord";
       };
     };
-
   };
 }
