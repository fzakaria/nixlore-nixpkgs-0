From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: fix tests
Date: Tue, 15 Sep 2026 07:46:09 +0000
Message-ID: <563500.patch.425b273d26a3@nixpkgs.nixlore.dev>
In-Reply-To: <563500@nixpkgs.nixlore.dev>
References: <563500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563500/commits/425b273d26a316829b46007084d727e1e8ddec0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdb7ab480ecad5c7aa7b01309b204a78b76f02cf)
---
 nixos/tests/metabase.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/metabase.nix b/nixos/tests/metabase.nix
index bf606d5d32cf..1a92f1740918 100644
--- a/nixos/tests/metabase.nix
+++ b/nixos/tests/metabase.nix
@@ -10,6 +10,7 @@
       { ... }:
       {
         services.metabase.enable = true;
+        virtualisation.memorySize = 2048;
       };
   };
 
