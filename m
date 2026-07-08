From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 08 Jul 2026 20:56:02 +0000
Message-ID: <539715.patch.0f0348e285e9@nixpkgs.nixlore.dev>
In-Reply-To: <539715@nixpkgs.nixlore.dev>
References: <539715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539715/commits/0f0348e285e9dbe011f695232891249610745ee9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 5e596553f08b..6f11a06ba4fb 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -363,7 +363,8 @@
       ];
     "aqvify" =
       ps: with ps; [
-      ]; # missing inputs: pyaqvify
+        pyaqvify
+      ];
     "aranet" =
       ps: with ps; [
         aioesphomeapi
@@ -7842,6 +7843,7 @@
     "apsystems"
     "aquacell"
     "aqualogic"
+    "aqvify"
     "aranet"
     "arcam_fmj"
     "arve"
