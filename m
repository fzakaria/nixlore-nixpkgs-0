From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/nspawn-container: fix typo in virtualisation.allInterfaces
Date: Fri, 12 Dec 2025 21:20:50 +0000
Message-ID: <470248.patch.46303ebf0931@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/46303ebf0931fb035ba905334af7d6ec8459b68d
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nspawn-container/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index cdcc68f4b98c..a16351856c40 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -114,7 +114,7 @@ in
       type = types.attrsOf interfaceType;
       readOnly = true;
       description = ''
-        All network interfaces for the VM. Combines
+        All network interfaces for the container. Combines
         {option}`virtualisation.vlans` and {option}`virtualisation.interfaces`.
       '';
       default = vlansNumbered // cfg.interfaces;
