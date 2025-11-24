From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: support prowl component
Date: Mon, 24 Nov 2025 01:44:59 +0000
Message-ID: <464430.patch.ff42177460d4@nixpkgs.nixlore.dev>
In-Reply-To: <464430@nixpkgs.nixlore.dev>
References: <464430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464430/commits/ff42177460d4d34ec140c0e5bff64c3991c90905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 1c819fccabf1..3dd771bb4a66 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4734,7 +4734,8 @@
       ];
     "prowl" =
       ps: with ps; [
-      ]; # missing inputs: prowlpy
+        prowlpy
+      ];
     "proximity" =
       ps: with ps; [
       ];
@@ -7715,6 +7716,7 @@
     "progettihwsw"
     "prometheus"
     "prosegur"
+    "prowl"
     "proximity"
     "prusalink"
     "ps4"
