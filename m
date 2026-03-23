From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: add py-nymta to mta component
Date: Mon, 23 Mar 2026 00:47:42 +0000
Message-ID: <502360.patch.c09f47d8f6ee@nixpkgs.nixlore.dev>
In-Reply-To: <502360@nixpkgs.nixlore.dev>
References: <502360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502360/commits/c09f47d8f6eec6cd49d47af422d7c544b5b0cf16
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index af346b199da5..0c1d856f9461 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4023,7 +4023,8 @@
       ];
     "mta" =
       ps: with ps; [
-      ]; # missing inputs: py-nymta
+        py-nymta
+      ];
     "mullvad" =
       ps: with ps; [
         mullvad-api
@@ -7800,6 +7801,7 @@
     "mqtt_json"
     "mqtt_room"
     "mqtt_statestream"
+    "mta"
     "mullvad"
     "music_assistant"
     "mutesync"
