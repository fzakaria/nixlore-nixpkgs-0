From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zsa: mention keymapp in the option description
Date: Mon, 28 Sep 2026 17:01:53 +0000
Message-ID: <567944.patch.a766152a81ec@nixpkgs.nixlore.dev>
In-Reply-To: <567944@nixpkgs.nixlore.dev>
References: <567944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567944/commits/a766152a81ecc2a304bd1ee0c133e8fcc14e2a36
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/keyboard/zsa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/keyboard/zsa.nix b/nixos/modules/hardware/keyboard/zsa.nix
index 607d1a5dfec0..e605e8170228 100644
--- a/nixos/modules/hardware/keyboard/zsa.nix
+++ b/nixos/modules/hardware/keyboard/zsa.nix
@@ -16,7 +16,7 @@ in
       udev rules for keyboards from ZSA like the ErgoDox EZ, Planck EZ and Moonlander Mark I.
       You need it when you want to flash a new configuration on the keyboard
       or use their live training in the browser.
-      You may want to install the wally-cli package
+      You may want to install the keymapp or wally-cli package
     '';
   };
 
