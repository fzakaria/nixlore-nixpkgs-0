From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/{,tests/}prowlarr: add connor-grady as maintainer
Date: Sat, 24 Oct 2026 06:55:30 +0000
Message-ID: <578186.patch.5b2529a0cd06@nixpkgs.nixlore.dev>
In-Reply-To: <578186@nixpkgs.nixlore.dev>
References: <578186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578186/commits/5b2529a0cd06064ecc2787a430a71723850ec694
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/servarr/prowlarr.nix | 2 ++
 nixos/tests/prowlarr.nix                         | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index 2ab36b5a881e..f27a5e32d638 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -78,4 +78,6 @@ in
       allowedTCPPorts = [ cfg.settings.server.port ];
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ connor-grady ];
 }
diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 555706873dd4..0800f0cacaa7 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -2,7 +2,7 @@
 
 {
   name = "prowlarr";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ connor-grady ];
 
   nodes.machine =
     { pkgs, ... }:
