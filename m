From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_39: fix patchdir patch dir
Date: Sun, 15 Mar 2026 13:43:40 +0000
Message-ID: <500068.patch.3bf9dd4d1f71@nixpkgs.nixlore.dev>
In-Reply-To: <500068@nixpkgs.nixlore.dev>
References: <500068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500068/commits/3bf9dd4d1f71361472c1531463b4e2f34d59f079
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
