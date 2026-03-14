From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] electron_39: fix patchdir patch dir
Date: Sat, 14 Mar 2026 22:01:33 +0000
Message-ID: <499929.patch.51068f68396c@nixpkgs.nixlore.dev>
In-Reply-To: <499929@nixpkgs.nixlore.dev>
References: <499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499929/commits/51068f68396ca8cb16dbc3cb363bfb85231b1f96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bf9dd4d1f71361472c1531463b4e2f34d59f079)
---
 .../tools/electron/39-angle-patchdir.patch       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/electron/39-angle-patchdir.patch b/pkgs/development/tools/electron/39-angle-patchdir.patch
index 3f4ea6de2262..e1ce962a8b5c 100644
--- a/pkgs/development/tools/electron/39-angle-patchdir.patch
+++ b/pkgs/development/tools/electron/39-angle-patchdir.patch
@@ -1,11 +1,11 @@
-diff --git a/patches/config.json b/patches/config.json
+diff --git a/electron/patches/config.json b/electron/patches/config.json
 index f5dbe8600f..9e1e5e0704 100644
---- a/patches/config.json
-+++ b/patches/config.json
+--- a/electron/patches/config.json
++++ b/electron/patches/config.json
 @@ -14,5 +14,5 @@
-   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
-   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
-   { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
--  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle/src" }
-+  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle" }
+   { "patch_dir": "src/electron/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
+   { "patch_dir": "src/electron/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
+   { "patch_dir": "src/electron/electron/patches/skia", "repo": "src/third_party/skia" },
+-  { "patch_dir": "src/electron/electron/patches/angle", "repo": "src/third_party/angle/src" }
++  { "patch_dir": "src/electron/electron/patches/angle", "repo": "src/third_party/angle" }
  ]
