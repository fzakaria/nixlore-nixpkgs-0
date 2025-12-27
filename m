From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] nixos/tests/terminal-emulators: remove xfce scope references
Date: Sat, 27 Dec 2025 02:31:44 +0000
Message-ID: <474484.patch.3949e90ece8a@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/3949e90ece8a940106597d603628225937111136
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/terminal-emulators.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 3f745b21f873..b5b8b084a94b 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -109,7 +109,7 @@ let
     # times out after spending many hours
     #wezterm.pkg = p: p.wezterm;
 
-    xfce4-terminal.pkg = p: p.xfce.xfce4-terminal;
+    xfce4-terminal.pkg = p: p.xfce4-terminal;
 
     xterm.pkg = p: p.xterm;
 
