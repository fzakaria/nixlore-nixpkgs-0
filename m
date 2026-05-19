From: "Leopold Johannes Meinel" <leo@meinel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] linux/hardened/patches/6.12: remove
Date: Tue, 19 May 2026 10:47:44 +0000
Message-ID: <521895.patch.b0fe6a843492@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/b0fe6a84349288e20c8668831a07858bca3f13b6
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index a366fbc8c989..0967ef424bce 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -1,12 +1 @@
-{
-    "6.12": {
-        "patch": {
-            "extra": "-hardened1",
-            "name": "linux-hardened-v6.12.85-hardened1.patch",
-            "sha256": "16hqi6nh53zxr8idpdib0m05hc213dijmn479ay06piwcm74j064",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.85-hardened1/linux-hardened-v6.12.85-hardened1.patch"
-        },
-        "sha256": "1v8a0z6znmr2m26l4744wndaimsh24zz6q4d7m4p8s0ayjcwjnp3",
-        "version": "6.12.85"
-    }
-}
+{}
