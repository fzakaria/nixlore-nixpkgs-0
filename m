From: "Mohammed" <88824957+m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chore: remove unused code
Date: Fri, 30 Jan 2026 15:32:22 +0000
Message-ID: <485372.patch.938dd03fe107@nixpkgs.nixlore.dev>
In-Reply-To: <485372@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372/commits/938dd03fe107985a698c322507eaae89e8a707b4
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index 14cdfb983115..8e3c7650eaa7 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -2,8 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  lazycommit,
-  testers,
   nix-update-script,
 }:
 buildGoModule rec {
