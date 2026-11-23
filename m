From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 19:22:09 +0000
Message-ID: <592228.patch.3f9030f731f8@nixpkgs.nixlore.dev>
In-Reply-To: <592228@nixpkgs.nixlore.dev>
References: <592228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592228/commits/3f9030f731f80d63504f221ad2340fd05291a4f0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 3be16a38ef79..7189c409458e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6666,7 +6666,8 @@
       ];
     "seafile" =
       ps: with ps; [
-      ]; # missing inputs: aioseafile
+        aioseafile
+      ];
     "search" =
       ps: with ps; [
       ];
@@ -9785,6 +9786,7 @@
     "scrape"
     "screenlogic"
     "script"
+    "seafile"
     "search"
     "season"
     "select"
