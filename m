From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: parse missing license
Date: Wed, 19 Aug 2026 08:23:49 +0000
Message-ID: <554223.patch.0676f9cc5bc7@nixpkgs.nixlore.dev>
In-Reply-To: <554223@nixpkgs.nixlore.dev>
References: <554223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554223/commits/0676f9cc5bc7716ba78c48938f9b9ec29f587417
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index e3e88e780701..1c59ee4e2171 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -87,6 +87,7 @@ LICENSE_NORMALIZATION = {
     "ISC": "lib.licenses.isc",
     "LGPL": "lib.licenses.free",  # Too unspecific
     "LGPL-2.0": "lib.licenses.lgpl2Only",
+    "LGPL-2.0-only": "lib.licenses.lgpl2Only",
     "LGPL-2.1": "lib.licenses.lgpl21Only",
     "LGPL-3.0": "lib.licenses.lgpl3Only",
     "MIT": "lib.licenses.mit",
