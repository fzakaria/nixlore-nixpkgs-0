From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] librewolf-unwrapped: fetch source from git
Date: Thu, 05 Feb 2026 16:52:45 +0000
Message-ID: <487343.patch.7d2561a41309@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/7d2561a413090e7b1ebe420c5092d2d8dd601e42
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now the source archive are disabled on the librewolf.dev instance
use git instead.
---
 pkgs/by-name/li/librewolf-unwrapped/src.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
index 2d95c207ce98..56278a1316f4 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -14,6 +14,7 @@ in
       domain = "librewolf.dev";
       owner = "librewolf";
       repo = "source";
+      forceFetchGit = true;
     }
   );
   firefox = fetchurl (
