From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] doc/openmpCheckPhaseHook: init
Date: Wed, 08 Jul 2026 08:13:01 +0000
Message-ID: <539501.patch.c603d87dad39@nixpkgs.nixlore.dev>
In-Reply-To: <539501@nixpkgs.nixlore.dev>
References: <539501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539501/commits/c603d87dad3987d9e833d001fa813789ddca0c63
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71fbdd6512fcf27434aa34bbb9a830c1a8a2068b)
---
 doc/hooks/index.md                     |  1 +
 doc/hooks/openmp-check-hook.section.md | 10 ++++++++++
 doc/redirects.json                     |  3 +++
 3 files changed, 14 insertions(+)
 create mode 100644 doc/hooks/openmp-check-hook.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index bac8306ff10e..e6c3af542f07 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -34,6 +34,7 @@ nodejs-install-manuals.section.md
 npm-build-hook.section.md
 npm-config-hook.section.md
 npm-install-hook.section.md
+openmp-check-hook.section.md
 patch-rc-path-hooks.section.md
 perl.section.md
 pkg-config.section.md
diff --git a/doc/hooks/openmp-check-hook.section.md b/doc/hooks/openmp-check-hook.section.md
new file mode 100644
index 000000000000..5a5842eb5e29
--- /dev/null
+++ b/doc/hooks/openmp-check-hook.section.md
@@ -0,0 +1,10 @@
+# openmpCheckPhaseHook {#setup-hook-omp-check}
+
+
+This hook can be used to setup a check phase that
+requires running a OpenMP application. It mostly
+serves to limit `OMP_NUM_THREADS` to avoid overloading
+build machines.
+
+This hook will not attempt to override an already existing
+definition of `OMP_NUM_THREADS` in the environment.
diff --git a/doc/redirects.json b/doc/redirects.json
index de13226671e4..8a822e998401 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2809,6 +2809,9 @@
   "setup-hook-mpi-check": [
     "index.html#setup-hook-mpi-check"
   ],
+  "setup-hook-omp-check": [
+    "index.html#setup-hook-omp-check"
+  ],
   "ninja": [
     "index.html#ninja"
   ],
