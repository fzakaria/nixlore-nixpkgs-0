From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 05:33:34 +0000
Message-ID: <560117.patch.691adff5ea1b@nixpkgs.nixlore.dev>
In-Reply-To: <560117@nixpkgs.nixlore.dev>
References: <560117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560117/commits/691adff5ea1b6d201cb4192818220a2aa517c7af
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..7bddda6d6e1d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6498,7 +6498,8 @@
       ps: with ps; [
         aiohasupervisor
         paho-mqtt
-      ]; # missing inputs: pysillaprism
+        pysillaprism
+      ];
     "simplefin" =
       ps: with ps; [
         simplefin4py
@@ -9212,6 +9213,7 @@
     "sigfox"
     "sighthound"
     "signal_messenger"
+    "silla_prism"
     "simplefin"
     "simplepush"
     "simplisafe"
