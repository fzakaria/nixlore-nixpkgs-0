From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 06 Jun 2026 22:51:33 +0000
Message-ID: <528969.patch.d2355e687492@nixpkgs.nixlore.dev>
In-Reply-To: <528969@nixpkgs.nixlore.dev>
References: <528969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528969/commits/d2355e6874920dd27972574382485446f1d1e723
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 1a99ba492369..ae44c39ba6aa 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2461,7 +2461,8 @@
       ];
     "guntamatic" =
       ps: with ps; [
-      ]; # missing inputs: guntamatic
+        guntamatic
+      ];
     "habitica" =
       ps: with ps; [
         habiticalib
@@ -8074,6 +8075,7 @@
     "group"
     "growatt_server"
     "guardian"
+    "guntamatic"
     "habitica"
     "hanna"
     "hardkernel"
