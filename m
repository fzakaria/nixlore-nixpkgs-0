From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 11 Oct 2026 23:45:38 +0000
Message-ID: <573014.patch.9c1c36c88875@nixpkgs.nixlore.dev>
In-Reply-To: <573014@nixpkgs.nixlore.dev>
References: <573014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573014/commits/9c1c36c88875e2a3fc76f77a404fe538af4091ba
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..b0547632b9fc 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4721,7 +4721,8 @@
       ];
     "my_pv" =
       ps: with ps; [
-      ]; # missing inputs: my-pv
+        my-pv
+      ];
     "myneomitis" =
       ps: with ps; [
         pyaxencoapi
@@ -9076,6 +9077,7 @@
     "music_assistant"
     "mutesync"
     "my"
+    "my_pv"
     "myneomitis"
     "myq"
     "mysensors"
