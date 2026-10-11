From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 11 Oct 2026 22:01:14 +0000
Message-ID: <572983.patch.ebd91abb7e59@nixpkgs.nixlore.dev>
In-Reply-To: <572983@nixpkgs.nixlore.dev>
References: <572983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572983/commits/ebd91abb7e594868e8f5a18289c1d0a8122d2f6f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..f5c957698ff0 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -594,7 +594,8 @@
       ];
     "axle_energy" =
       ps: with ps; [
-      ]; # missing inputs: aioaxlevpp
+        aioaxlevpp
+      ];
     "azure_data_explorer" =
       ps:
       with ps;
@@ -8510,6 +8511,7 @@
     "aws"
     "aws_s3"
     "axis"
+    "axle_energy"
     "azure_data_explorer"
     "azure_devops"
     "azure_event_hub"
