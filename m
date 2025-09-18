From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: fix default http port
Date: Thu, 18 Sep 2025 14:03:36 +0000
Message-ID: <444033.patch.af89f21de9e4@nixpkgs.nixlore.dev>
In-Reply-To: <444033@nixpkgs.nixlore.dev>
References: <444033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444033/commits/af89f21de9e4c49853d8737e946ca65f3916db13
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was missed in the prior review and overlaps with the TCP port.
---
 nixos/modules/services/audio/snapserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index 9fcaa2f2c158..84904d920870 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -176,7 +176,7 @@ in
 
               port = mkOption {
                 type = types.port;
-                default = 1705;
+                default = 1780;
                 description = ''
                   Port to listen on for snapclient connections.
                 '';
