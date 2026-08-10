From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 10 Aug 2026 21:52:02 +0000
Message-ID: <551290.patch.bb739a9e9aed@nixpkgs.nixlore.dev>
In-Reply-To: <551290@nixpkgs.nixlore.dev>
References: <551290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551290/commits/bb739a9e9aedcca65e220e2d9cd96e8c12da889d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 9d6544f23ebf..211bf84a8607 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2417,7 +2417,8 @@
       ];
     "google_health" =
       ps: with ps; [
-      ]; # missing inputs: google-health-api
+        google-health-api
+      ];
     "google_mail" =
       ps: with ps; [
         google-api-python-client
@@ -8329,6 +8330,7 @@
     "google_cloud"
     "google_drive"
     "google_generative_ai_conversation"
+    "google_health"
     "google_mail"
     "google_photos"
     "google_pubsub"
