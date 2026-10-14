From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 03:35:11 +0000
Message-ID: <573868.patch.6ff6bf7239cf@nixpkgs.nixlore.dev>
In-Reply-To: <573868@nixpkgs.nixlore.dev>
References: <573868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573868/commits/6ff6bf7239cff6bc9a81db58c24b0827a300689b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..d1344d1e065f 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7878,7 +7878,8 @@
       ];
     "vitesy" =
       ps: with ps; [
-      ]; # missing inputs: aiovitesy
+        aiovitesy
+      ];
     "vivotek" =
       ps: with ps; [
         libpyvivotek
@@ -9528,6 +9529,7 @@
     "victron_remote_monitoring"
     "vilfo"
     "vistapool"
+    "vitesy"
     "vivotek"
     "vizio"
     "vlc_telnet"
