From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 17:25:33 +0000
Message-ID: <589592.patch.64badd7fc69d@nixpkgs.nixlore.dev>
In-Reply-To: <589592@nixpkgs.nixlore.dev>
References: <589592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589592/commits/64badd7fc69da0a215de059e9a627869811d9662
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index aab0a5cbef3a..e74a6b8b2b20 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2924,7 +2924,8 @@
       ];
     "helty_cloud" =
       ps: with ps; [
-      ]; # missing inputs: pyheltycloud
+        pyheltycloud
+      ];
     "heos" =
       ps: with ps; [
         pyheos
@@ -9234,6 +9235,7 @@
     "hdmi_cec"
     "hegel"
     "helty"
+    "helty_cloud"
     "heos"
     "here_travel_time"
     "hikvision"
