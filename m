From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Fri, 20 Nov 2026 22:08:05 +0000
Message-ID: <591031.patch.12583d2b1c33@nixpkgs.nixlore.dev>
In-Reply-To: <591031@nixpkgs.nixlore.dev>
References: <591031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591031/commits/12583d2b1c330fa6f72e03126631f8ff3392085b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7112045bc04d..a9d75706b886 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3161,7 +3161,8 @@
       ];
     "hp_printer" =
       ps: with ps; [
-      ]; # missing inputs: aiohpprinter
+        aiohpprinter
+      ];
     "hr_energy_qube" =
       ps: with ps; [
         ifaddr
@@ -9289,6 +9290,7 @@
     "honeywell_string_lights"
     "hortimax"
     "hotspring"
+    "hp_printer"
     "hr_energy_qube"
     "html5"
     "http"
