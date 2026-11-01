From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 01 Nov 2026 19:36:37 +0000
Message-ID: <581897.patch.db5cd861aed3@nixpkgs.nixlore.dev>
In-Reply-To: <581897@nixpkgs.nixlore.dev>
References: <581897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581897/commits/db5cd861aed3d8685b2b81cbbe0ec8e0b4f21c8d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index fb0dac5d7901..13a9960f729a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2167,8 +2167,7 @@
       ];
     "flipr" =
       ps: with ps; [
-        flipr-api
-      ];
+      ]; # missing inputs: flipr-api
     "flo" =
       ps: with ps; [
         aioflo
@@ -8735,7 +8734,6 @@
     "flexit"
     "flexit_bacnet"
     "flic"
-    "flipr"
     "flo"
     "flow_it"
     "flume"
