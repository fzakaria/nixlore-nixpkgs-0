From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 06:09:13 +0000
Message-ID: <560124.patch.feea905076ea@nixpkgs.nixlore.dev>
In-Reply-To: <560124@nixpkgs.nixlore.dev>
References: <560124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560124/commits/feea905076ea4cee29b36db7d6d803a4d35d8c88
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..82c6d6bff557 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2923,7 +2923,8 @@
       ]; # missing inputs: aiohortos
     "hotspring" =
       ps: with ps; [
-      ]; # missing inputs: python-hotspring
+        python-hotspring
+      ];
     "hp_ilo" =
       ps: with ps; [
         python-hpilo
@@ -8738,6 +8739,7 @@
     "homeworks"
     "honeywell"
     "honeywell_string_lights"
+    "hotspring"
     "hr_energy_qube"
     "html5"
     "http"
