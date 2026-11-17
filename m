From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 17:02:45 +0000
Message-ID: <589583.patch.90949a656af7@nixpkgs.nixlore.dev>
In-Reply-To: <589583@nixpkgs.nixlore.dev>
References: <589583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589583/commits/90949a656af7917366e3ef0205b187587f79e40e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index aab0a5cbef3a..8a8ad9b18342 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2878,7 +2878,8 @@
       ];
     "hase_iq" =
       ps: with ps; [
-      ]; # missing inputs: pyhaseiq
+        pyhaseiq
+      ];
     "hassio" =
       ps: with ps; [
         aiohasupervisor
@@ -9228,6 +9229,7 @@
     "hardware"
     "harman_luxury"
     "harmony"
+    "hase_iq"
     "hassio"
     "hddtemp"
     "hdfury"
