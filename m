From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmux: add ethancedwards8 to maintainers
Date: Thu, 22 Jan 2026 02:49:55 +0000
Message-ID: <482522.patch.fea20d1accfb@nixpkgs.nixlore.dev>
In-Reply-To: <482522@nixpkgs.nixlore.dev>
References: <482522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482522/commits/fea20d1accfb70c6cfd8465b288208184ad433bb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintian a pretty popular tmux plugin and would like to get more
involved in the NixOS tmux community.

Link: https://github.com/dracula/tmux

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tm/tmux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 05c323f106dd..d3907e4b164e 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     mainProgram = "tmux";
     maintainers = with lib.maintainers; [
+      ethancedwards8
       fpletz
     ];
   };
