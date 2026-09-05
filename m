From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 02:08:00 +0000
Message-ID: <560082.patch.b227adce6c99@nixpkgs.nixlore.dev>
In-Reply-To: <560082@nixpkgs.nixlore.dev>
References: <560082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560082/commits/b227adce6c998ab71b4d010d7a694d537ef1412d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index fbdfe4db5f13..760608997ab1 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2924,7 +2924,8 @@
       ];
     "hortimax" =
       ps: with ps; [
-      ]; # missing inputs: aiohortos
+        aiohortos
+      ];
     "hotspring" =
       ps: with ps; [
         python-hotspring
@@ -8755,6 +8756,7 @@
     "homeworks"
     "honeywell"
     "honeywell_string_lights"
+    "hortimax"
     "hotspring"
     "hr_energy_qube"
     "html5"
