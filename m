From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] luarocks-packages-updater: normalize GPL-2.0+
Date: Thu, 04 Jun 2026 15:24:45 +0000
Message-ID: <528000.patch.6ddaa3a80bc6@nixpkgs.nixlore.dev>
In-Reply-To: <528000@nixpkgs.nixlore.dev>
References: <528000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528000/commits/6ddaa3a80bc6b01a1889f1324ba05449b2339f98
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 21d5b9026d90..951d5fddf4dd 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -76,6 +76,7 @@ LICENSE_NORMALIZATION = {
     "BSD-3-Clause": "lib.licenses.bsd3",
     "GPL-2+": "lib.licenses.gpl2Plus",
     "GPL-2.0": "lib.licenses.gpl2Only",
+    "GPL-2.0+": "lib.licenses.gpl2Plus",
     "GPL-2.0-only": "lib.licenses.gpl2Only",
     "GPL-2.0-or-later": "lib.licenses.gpl2Plus",
     "GPL-3.0": "lib.licenses.gpl3Only",
