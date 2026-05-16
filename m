From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ragnarwm: add removed module
Date: Sat, 16 May 2026 13:11:57 +0000
Message-ID: <520913.patch.1c289ce141f5@nixpkgs.nixlore.dev>
In-Reply-To: <520913@nixpkgs.nixlore.dev>
References: <520913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520913/commits/1c289ce141f5c2b2e32be53023fdaaa6893c9f14
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup for https://github.com/NixOS/nixpkgs/pull/335427

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 nixos/modules/rename.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 5dbd2a2d09f2..c399b6e6a193 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -390,6 +390,10 @@ in
       as the underlying package isn't being maintained. Working alternatives are
       libinput and synaptics.
     '')
+    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "ragnarwm" ] ''
+      The services.xserver.windowManager.ragnarwm module has been removed
+      because the corresponding package was removed from nixpkgs.
+    '')
     (mkRemovedOptionModule [
       "services"
       "xmr-stak"
