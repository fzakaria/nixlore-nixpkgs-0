From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: update component packages
Date: Mon, 12 Oct 2026 01:57:13 +0000
Message-ID: <573045.patch.b633fa9d833c@nixpkgs.nixlore.dev>
In-Reply-To: <573045@nixpkgs.nixlore.dev>
References: <573045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573045/commits/b633fa9d833ce8dbfb00af0ebda24b48c01c426e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..3c3c0dfd5fee 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6036,7 +6036,8 @@
       ];
     "rejseplanen" =
       ps: with ps; [
-      ]; # missing inputs: pyrejseplan
+        pyrejseplan
+      ];
     "remember_the_milk" =
       ps: with ps; [
         aiortm
@@ -9265,6 +9266,7 @@
     "redgtech"
     "refoss"
     "rehlko"
+    "rejseplanen"
     "remember_the_milk"
     "remote"
     "remote_calendar"
