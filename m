From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/actkbd: use long form options
Date: Sun, 15 Mar 2026 20:53:43 +0000
Message-ID: <500207.patch.bca83b1884f0@nixpkgs.nixlore.dev>
In-Reply-To: <500207@nixpkgs.nixlore.dev>
References: <500207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500207/commits/bca83b1884f09db8887ead0ae5ccdcc37b58e421
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code is mostly read, not written. I prefer using long-form cli options
whenever possible.
---
 nixos/modules/services/hardware/actkbd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
index 5a5b4374a96c..3366e7b7bde1 100644
--- a/nixos/modules/services/hardware/actkbd.nix
+++ b/nixos/modules/services/hardware/actkbd.nix
@@ -139,7 +139,7 @@ in
       };
       serviceConfig = {
         Type = "exec";
-        ExecStart = "${pkgs.actkbd}/bin/actkbd -c ${configFile} -d %I";
+        ExecStart = "${pkgs.actkbd}/bin/actkbd --config ${configFile} --device %I";
       };
     };
 
