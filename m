From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cinnamon: Add superlight by default
Date: Sat, 24 Oct 2026 11:35:22 +0000
Message-ID: <578293.patch.d5ef8f6fc67f@nixpkgs.nixlore.dev>
In-Reply-To: <578293@nixpkgs.nixlore.dev>
References: <578293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578293/commits/d5ef8f6fc67fec2eabb8d047bdd5fd369082fb2e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index b356c55ec122..12d69e2e2c0a 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -282,6 +282,7 @@ in
           xreader
           xed-editor
           pix
+          superlight
 
           # external apps shipped with linux-mint
           celluloid
