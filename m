From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests: fix ghostty test in terminal-emulators
Date: Tue, 27 Oct 2026 17:02:13 +0000
Message-ID: <579717.patch.b5dcd1400bc6@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717/commits/b5dcd1400bc6214da100d70195abebc61ade3ac7
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6451520553

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 nixos/tests/terminal-emulators.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index e0913974b86d..7a9489c58fbd 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -39,6 +39,7 @@ let
     germinal.pkg = p: p.germinal;
 
     ghostty.pkg = p: p.ghostty;
+    ghostty.cmd = "ghostty -e $command";
 
     gnome-terminal.pkg = p: p.gnome-terminal;
 
