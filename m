From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 05:47:19 +0000
Message-ID: <560120.patch.713bd7d00c0c@nixpkgs.nixlore.dev>
In-Reply-To: <560120@nixpkgs.nixlore.dev>
References: <560120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560120/commits/713bd7d00c0c8e4e6b5265554f9c0a8e80872f0c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..8d0aa3385ea7 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6721,7 +6721,8 @@
       ];
     "somfy_mylink" =
       ps: with ps; [
-      ]; # missing inputs: pysomfymylink
+        pysomfymylink
+      ];
     "sonarr" =
       ps: with ps; [
         aiopyarr
@@ -9242,6 +9243,7 @@
     "solarman"
     "solax"
     "soma"
+    "somfy_mylink"
     "sonarr"
     "songpal"
     "sonos"
