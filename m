From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] electron-chromedriver_45: init at 45.0.0
Date: Sun, 25 Oct 2026 17:31:27 +0000
Message-ID: <578912.patch.938afdc8bd5e@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912/commits/938afdc8bd5ed5e4d9abea9ec2e52480e47bda1f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialise automatically with
pkgs/development/tools/electron/binary/update.py update -v 45 -c
plus manual registry inside all-packages.nix

- Changelog: https://github.com/electron/electron/releases/tag/v45.0.0
---
 pkgs/development/tools/electron/chromedriver/info.json | 9 +++++++++
 pkgs/top-level/all-packages.nix                        | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 118563ee5024..310c36e64886 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -57,5 +57,14 @@
             "x86_64-linux": "3bc92381261d31254d3921a15015bde389ce65c8a1c475d7f2dcad524e13e1b0"
         },
         "version": "44.9.3"
+    },
+    "45": {
+        "hashes": {
+            "aarch64-darwin": "cf4d339afac476fd2243e70ae13bb85aee369dd304264d7e496987da13ef7fc6",
+            "aarch64-linux": "1a01626457253700878259012ececf3893cd119764697ab8e252a85357923cdf",
+            "headers": "1xwf0ph68l3479v11n2rfzgyg8rfwi81whb10ngbalsc1v2jy68s",
+            "x86_64-linux": "2f9fe502402dfca1304454220db4c291055dff2148b4a4338707b50c45b713a5"
+        },
+        "version": "45.0.0"
     }
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e44441e100b7..b8d81bcb0d80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4590,6 +4590,7 @@ with pkgs;
     electron-chromedriver_42
     electron-chromedriver_43
     electron-chromedriver_44
+    electron-chromedriver_45
     ;
 
   inherit
