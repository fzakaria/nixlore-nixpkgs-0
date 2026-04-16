From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "nixosTests.rasdaemon: mark as broken"
Date: Thu, 16 Apr 2026 01:21:20 +0000
Message-ID: <510461.patch.bb3fb72adea5@nixpkgs.nixlore.dev>
In-Reply-To: <510461@nixpkgs.nixlore.dev>
References: <510461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510461/commits/bb3fb72adea545ef02488ac2cfa6870e497f99a7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 57d2a63b1106999ce6436db91cc20bac967c1cc0.
---
 nixos/tests/rasdaemon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/rasdaemon.nix b/nixos/tests/rasdaemon.nix
index a67c34578a6a..b6f6bcbe658b 100644
--- a/nixos/tests/rasdaemon.nix
+++ b/nixos/tests/rasdaemon.nix
@@ -3,7 +3,6 @@
   name = "rasdaemon";
   meta = {
     inherit (pkgs.rasdaemon.meta) maintainers;
-    broken = true; # test timed out
   };
 
   nodes.machine =
