From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-genconf: inherit license in wrapper
Date: Fri, 11 Sep 2026 05:40:37 +0000
Message-ID: <562152.patch.599dff55e2c5@nixpkgs.nixlore.dev>
In-Reply-To: <562152@nixpkgs.nixlore.dev>
References: <562152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562152/commits/599dff55e2c5607627af6d8672b31cd6b90d3607
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-genconf.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/klipper/klipper-genconf.nix b/pkgs/servers/klipper/klipper-genconf.nix
index 919fe8e6c97e..793fff6c5be6 100644
--- a/pkgs/servers/klipper/klipper-genconf.nix
+++ b/pkgs/servers/klipper/klipper-genconf.nix
@@ -18,4 +18,6 @@ writeShellApplication {
     printf "\nYour firmware configuration for klipper:\n\n"
     cat config
   '';
+
+  meta.license = klipper.meta.license;
 }
