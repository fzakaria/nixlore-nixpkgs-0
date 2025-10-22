From: "Sav Tripodi" <42227195+savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hugo: add savtrip as maintainer
Date: Wed, 22 Oct 2025 07:51:21 +0000
Message-ID: <454475.patch.eef57ef901a7@nixpkgs.nixlore.dev>
In-Reply-To: <454475@nixpkgs.nixlore.dev>
References: <454475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454475/commits/eef57ef901a7c7a1b241eed28d6423998559eb6a
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 075233ed7010..c29355592438 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -83,6 +83,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       Br1ght0ne
       Frostman
+      savtrip
     ];
   };
 })
