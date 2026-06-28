From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] calamares-nixos-extensions: use renamed libinput option
Date: Sun, 28 Jun 2026 09:20:28 +0000
Message-ID: <536241.patch.578f4a9d7f67@nixpkgs.nixlore.dev>
In-Reply-To: <536241@nixpkgs.nixlore.dev>
References: <536241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536241/commits/578f4a9d7f6705a08290dbbcc6bb7ee7b1197279
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the newer `services.libinput` option instead of the deprecated
`services.xserver.libinput` option.
---
 .../ca/calamares-nixos-extensions/src/modules/nixos/main.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 37f175676b99..56d200bb6979 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -239,7 +239,7 @@ cfgmisc = """  # Enable CUPS to print documents.
   };
 
   # Enable touchpad support (enabled default in most desktopManager).
-  # services.xserver.libinput.enable = true;
+  # services.libinput.enable = true;
 
 """
 cfgusers = """  # Define a user account. Don't forget to set a password with ‘passwd’.
