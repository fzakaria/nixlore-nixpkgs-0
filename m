From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 10 May 2026 04:58:08 +0000
Message-ID: <518575.patch.62ffd2d115d0@nixpkgs.nixlore.dev>
In-Reply-To: <518575@nixpkgs.nixlore.dev>
References: <518575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518575/commits/62ffd2d115d0d5720df13dfa1ac0bcee2c2cbefe
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 1d6ef8b616ab..df741f9bd7bc 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4650,7 +4650,8 @@
       ];
     "opnsense" =
       ps: with ps; [
-      ]; # missing inputs: aiopnsense
+        aiopnsense
+      ];
     "opower" =
       ps: with ps; [
         fnv-hash-fast
@@ -8125,6 +8126,7 @@
     "opentherm_gw"
     "openuv"
     "openweathermap"
+    "opnsense"
     "opower"
     "oralb"
     "orvibo"
