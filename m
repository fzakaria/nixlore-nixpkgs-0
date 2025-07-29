From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: Add myself as maintainer
Date: Tue, 29 Jul 2025 12:03:42 +0000
Message-ID: <429333.patch.72ac8205b192@nixpkgs.nixlore.dev>
In-Reply-To: <429333@nixpkgs.nixlore.dev>
References: <429333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429333/commits/72ac8205b1927d0151a8d76bfe9c419f84034f09
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 17a97a464f87..cf40619c6229 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -85,6 +85,7 @@ buildGoModule (
       maintainers = with lib.maintainers; [
         arjan-s
         fpletz
+        matthiasbeyer
       ];
     };
   }
