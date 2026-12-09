From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: fetch source from git
Date: Wed, 09 Dec 2026 17:46:04 +0000
Message-ID: <599947.patch.7d2561a41309@nixpkgs.nixlore.dev>
In-Reply-To: <599947@nixpkgs.nixlore.dev>
References: <599947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599947/commits/7d2561a413090e7b1ebe420c5092d2d8dd601e42
X-GitHub-Login: mBornand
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
