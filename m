From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/console: remove empty line to improve readability
Date: Fri, 09 Jan 2026 14:36:06 +0000
Message-ID: <478427.patch.f3c7eafb2ebf@nixpkgs.nixlore.dev>
In-Reply-To: <478427@nixpkgs.nixlore.dev>
References: <478427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478427/commits/f3c7eafb2ebff7634c57c3f3df53d290b0feeec0
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index d0672c792bf8..8db6c31091cb 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -103,7 +103,6 @@ in
         Colors must be in hexadecimal format and listed in
         order from color 0 to color 15.
       '';
-
     };
 
     packages = lib.mkOption {
