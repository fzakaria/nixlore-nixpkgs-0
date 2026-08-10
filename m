From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 10 Aug 2026 22:16:50 +0000
Message-ID: <551294.patch.658c8e7eff4d@nixpkgs.nixlore.dev>
In-Reply-To: <551294@nixpkgs.nixlore.dev>
References: <551294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551294/commits/658c8e7eff4d5ce0ba83a66ba59214b46acc7eee
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index e7011b8d99c0..86d3f907729e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2551,7 +2551,8 @@
       ];
     "harbor" =
       ps: with ps; [
-      ]; # missing inputs: harbor-python
+        harbor-python
+      ];
     "hardkernel" =
       ps: with ps; [
         aiohasupervisor
@@ -8357,6 +8358,7 @@
     "guntamatic"
     "habitica"
     "hanna"
+    "harbor"
     "hardkernel"
     "hardware"
     "harmony"
