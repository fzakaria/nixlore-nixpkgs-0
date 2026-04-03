From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Fri, 03 Apr 2026 06:01:54 +0000
Message-ID: <506216.patch.20622f4bc543@nixpkgs.nixlore.dev>
In-Reply-To: <506216@nixpkgs.nixlore.dev>
References: <506216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506216/commits/20622f4bc543d87493da49fd9bfd3742f38d6ef8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 46466ac38b74..d6e6f1db85f1 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -908,11 +908,12 @@
         home-assistant-intents
         ifaddr
         mutagen
+        pycasperglow
         pymicro-vad
         pyspeex-noise
         serialx
         zeroconf
-      ]; # missing inputs: pycasperglow
+      ];
     "cast" =
       ps: with ps; [
         aiohasupervisor
@@ -7565,6 +7566,7 @@
     "cambridge_audio"
     "camera"
     "canary"
+    "casper_glow"
     "cast"
     "ccm15"
     "cert_expiry"
