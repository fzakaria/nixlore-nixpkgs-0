From: "Leopold Johannes Meinel" <leo@meinel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux/hardened/patches/6.12: remove
Date: Sat, 09 May 2026 21:47:20 +0000
Message-ID: <518508.patch.8cb63b034033@nixpkgs.nixlore.dev>
In-Reply-To: <518508@nixpkgs.nixlore.dev>
References: <518508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518508/commits/8cb63b03403386b0660b6a4d61b804acd17f8d7a
X-GitHub-Login: leomeinel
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
