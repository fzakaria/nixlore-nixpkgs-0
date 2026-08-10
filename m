From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: fix tests
Date: Mon, 10 Aug 2026 12:01:12 +0000
Message-ID: <551107.patch.cdb7ab480eca@nixpkgs.nixlore.dev>
In-Reply-To: <551107@nixpkgs.nixlore.dev>
References: <551107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551107/commits/cdb7ab480ecad5c7aa7b01309b204a78b76f02cf
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
