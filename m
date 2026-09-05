From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 00:41:23 +0000
Message-ID: <560063.patch.ece67f990f47@nixpkgs.nixlore.dev>
In-Reply-To: <560063@nixpkgs.nixlore.dev>
References: <560063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560063/commits/ece67f990f47beee6b2d7d9bb0c588faf5b32387
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..31fea58c54fb 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2169,9 +2169,10 @@
       ];
     "flow_it" =
       ps: with ps; [
+        flow-it-api
         ifaddr
         zeroconf
-      ]; # missing inputs: flow-it-api
+      ];
     "flume" =
       ps: with ps; [
         pyflume
@@ -8617,6 +8618,7 @@
     "flic"
     "flipr"
     "flo"
+    "flow_it"
     "flume"
     "fluss"
     "flux"
