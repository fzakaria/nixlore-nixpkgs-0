From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 09 Aug 2025 17:09:52 +0000
Message-ID: <432310.patch.ad12015c9d9c@nixpkgs.nixlore.dev>
In-Reply-To: <432310@nixpkgs.nixlore.dev>
References: <432310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432310/commits/ad12015c9d9c8bef8f6ac859649f0d19d98eb936
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 09a98b9fa0d3..d3245ce4a391 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4153,8 +4153,9 @@
       ];
     "onkyo" =
       ps: with ps; [
+        aioonkyo
         ifaddr
-      ]; # missing inputs: aioonkyo
+      ];
     "onvif" =
       ps: with ps; [
         ha-ffmpeg
@@ -7432,6 +7433,7 @@
     "ondilo_ico"
     "onedrive"
     "onewire"
+    "onkyo"
     "onvif"
     "open_meteo"
     "openai_conversation"
