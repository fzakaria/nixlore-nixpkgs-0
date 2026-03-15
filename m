From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: add teltasync to teltonika component
Date: Sun, 15 Mar 2026 18:25:09 +0000
Message-ID: <500170.patch.6825ae667555@nixpkgs.nixlore.dev>
In-Reply-To: <500170@nixpkgs.nixlore.dev>
References: <500170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500170/commits/6825ae66755587221df5feb468b6cb059e741c8d
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a52cefb6061c..17cf0605fd77 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6184,7 +6184,8 @@
       ];
     "teltonika" =
       ps: with ps; [
-      ]; # missing inputs: teltasync
+        teltasync
+      ];
     "temper" =
       ps: with ps; [
         temperusb
@@ -8124,6 +8125,7 @@
     "telegram"
     "telegram_bot"
     "tellduslive"
+    "teltonika"
     "temper"
     "template"
     "tesla_fleet"
