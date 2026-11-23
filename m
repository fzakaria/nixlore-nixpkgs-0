From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 21:30:20 +0000
Message-ID: <592275.patch.44b9abb4bf48@nixpkgs.nixlore.dev>
In-Reply-To: <592275@nixpkgs.nixlore.dev>
References: <592275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592275/commits/44b9abb4bf48d21df6c9971b272280c5002cac80
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..8d5cbfba26cd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6929,7 +6929,8 @@
       ];
     "skoda" =
       ps: with ps; [
-      ]; # missing inputs: skoda-public-api
+        skoda-public-api
+      ];
     "sky_hub" =
       ps: with ps; [
         pyskyqhub
@@ -9804,6 +9805,7 @@
     "simplepush"
     "simplisafe"
     "siren"
+    "skoda"
     "sky_hub"
     "sky_remote"
     "skybell"
