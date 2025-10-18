From: "KMalone42" <159460593+KMalone42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aligned option description to actual options
Date: Sat, 18 Oct 2025 00:35:33 +0000
Message-ID: <453084.patch.49fbb4e8adce@nixpkgs.nixlore.dev>
In-Reply-To: <453084@nixpkgs.nixlore.dev>
References: <453084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453084/commits/49fbb4e8adcee96118dd2c56e240a270eab0f45e
X-GitHub-Login: KMalone42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is no longer valid, the option now is gtk3
---
 nixos/modules/config/qt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index d78d4f092b72..9aee3335edf5 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -157,7 +157,7 @@ in
 
           The options are
           - `gnome`: Use GNOME theme with [qgnomeplatform](https://github.com/FedoraQt/QGnomePlatform)
-          - `gtk2`: Use GTK theme with [qtstyleplugins](https://github.com/qt/qtstyleplugins)
+          - `gtk3`: Use GTK theme with [qtstyleplugins](https://github.com/qt/qtstyleplugins)
           - `kde`: Use Qt settings from Plasma 5.
           - `kde6`: Use Qt settings from Plasma 6.
           - `lxqt`: Use LXQt style set using the [lxqt-config-appearance](https://github.com/lxqt/lxqt-config)
