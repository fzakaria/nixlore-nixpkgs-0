From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_39: fix patch_dir
Date: Sun, 15 Mar 2026 21:57:39 +0000
Message-ID: <500223.patch.336fd4210d57@nixpkgs.nixlore.dev>
In-Reply-To: <500223@nixpkgs.nixlore.dev>
References: <500223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500223/commits/336fd4210d57fd69e9e7f14af9f54849efde7fe7
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../development/tools/electron/39-angle-patchdir.patch | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/39-angle-patchdir.patch b/pkgs/development/tools/electron/39-angle-patchdir.patch
index e1ce962a8b5c..1b53bfb2aa85 100644
--- a/pkgs/development/tools/electron/39-angle-patchdir.patch
+++ b/pkgs/development/tools/electron/39-angle-patchdir.patch
@@ -3,9 +3,9 @@ index f5dbe8600f..9e1e5e0704 100644
 --- a/electron/patches/config.json
 +++ b/electron/patches/config.json
 @@ -14,5 +14,5 @@
-   { "patch_dir": "src/electron/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
-   { "patch_dir": "src/electron/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
-   { "patch_dir": "src/electron/electron/patches/skia", "repo": "src/third_party/skia" },
--  { "patch_dir": "src/electron/electron/patches/angle", "repo": "src/third_party/angle/src" }
-+  { "patch_dir": "src/electron/electron/patches/angle", "repo": "src/third_party/angle" }
+   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
+   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
+   { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
+-  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle/src" }
++  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle" }
  ]
