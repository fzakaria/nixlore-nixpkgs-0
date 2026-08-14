From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] calamares-nixos-extensions: use renamed libinput option
Date: Fri, 14 Aug 2026 14:42:22 +0000
Message-ID: <552667.patch.6c46a3a3a561@nixpkgs.nixlore.dev>
In-Reply-To: <552667@nixpkgs.nixlore.dev>
References: <552667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552667/commits/6c46a3a3a56181b5e46a087dd7819e00f1105984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the newer `services.libinput` option instead of the deprecated
`services.xserver.libinput` option.

(cherry picked from commit 578f4a9d7f6705a08290dbbcc6bb7ee7b1197279)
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
