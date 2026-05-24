From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add section for writableTmpDirAsHomeHook
Date: Sun, 24 May 2026 16:18:15 +0000
Message-ID: <523665.patch.2643cf7817ee@nixpkgs.nixlore.dev>
In-Reply-To: <523665@nixpkgs.nixlore.dev>
References: <523665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523665/commits/2643cf7817ee4fd5e8d63eb058a9f754811fe534
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/index.md                                | 1 +
 doc/hooks/writable-tmpdir-as-home-hook.section.md | 5 +++++
 doc/redirects.json                                | 3 +++
 3 files changed, 9 insertions(+)
 create mode 100644 doc/hooks/writable-tmpdir-as-home-hook.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index bac8306ff10e..18f66a7ddc05 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -48,6 +48,7 @@ unzip.section.md
 validatePkgConfig.section.md
 versionCheckHook.section.md
 waf.section.md
+writable-tmpdir-as-home-hook.section.md
 zig.section.md
 xcbuild.section.md
 xfce4-dev-tools.section.md
diff --git a/doc/hooks/writable-tmpdir-as-home-hook.section.md b/doc/hooks/writable-tmpdir-as-home-hook.section.md
new file mode 100644
index 000000000000..2e530ff12e2a
--- /dev/null
+++ b/doc/hooks/writable-tmpdir-as-home-hook.section.md
@@ -0,0 +1,5 @@
+# writableTmpDirAsHomeHook {#writableTmpDirAsHomeHook}
+
+This setup hook provides a writable home directory for packages that require it.
+
+To use, just add the hook to the `nativeBuildInputs` of the package.
diff --git a/doc/redirects.json b/doc/redirects.json
index 646b12a5a077..7c43a439ce01 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1016,6 +1016,9 @@
   "tar-files": [
     "index.html#tar-files"
   ],
+  "writableTmpDirAsHomeHook": [
+    "index.html#writableTmpDirAsHomeHook"
+  ],
   "x86_64-darwin-26.05": [
     "release-notes.html#x86_64-darwin-26.05"
   ],
