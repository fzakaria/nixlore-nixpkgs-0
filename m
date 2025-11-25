From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] nixos/cinnamon: add inxi
Date: Tue, 25 Nov 2025 15:49:38 +0000
Message-ID: <464969.patch.da6f786af727@nixpkgs.nixlore.dev>
In-Reply-To: <464969@nixpkgs.nixlore.dev>
References: <464969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464969/commits/da6f786af727a694b270b5acceacc45875302fa5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/blob/6.4.13/files/usr/share/cinnamon/cinnamon-settings/modules/cs_info.py#L210
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index d70dbb92983e..c29aa0f68f86 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -174,6 +174,7 @@ in
             cinnamon-translations
 
             # utils needed by some scripts
+            inxi
             killall
 
             # session requirements
