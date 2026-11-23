From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 21:35:43 +0000
Message-ID: <592276.patch.e9db391fc228@nixpkgs.nixlore.dev>
In-Reply-To: <592276@nixpkgs.nixlore.dev>
References: <592276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592276/commits/e9db391fc2284252742330c26809b323309bcbb2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..ec6ec4e3f739 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7016,7 +7016,8 @@
       ];
     "smartyplants" =
       ps: with ps; [
-      ]; # missing inputs: pysmartyplants
+        pysmartyplants
+      ];
     "smhi" =
       ps: with ps; [
         pysmhi
@@ -9819,6 +9820,7 @@
     "smartthings"
     "smarttub"
     "smarty"
+    "smartyplants"
     "smhi"
     "smlight"
     "smtp"
