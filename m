From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/cmake: document cmakeBuildType
Date: Fri, 12 Sep 2025 10:43:46 +0000
Message-ID: <442334.patch.b81f3da181ac@nixpkgs.nixlore.dev>
In-Reply-To: <442334@nixpkgs.nixlore.dev>
References: <442334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442334/commits/b81f3da181ac2ea47efbd75f1b5bec03a9d0449f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/cmake.section.md | 8 ++++++++
 doc/redirects.json         | 3 +++
 2 files changed, 11 insertions(+)

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index 427a03a73986..afaa5b21bcf1 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -30,6 +30,14 @@ This setting has no tangible effect when running the build in a sandboxed deriva
 
 The default value is `build`.
 
+#### `cmakeBuildType` {#cmake-build-type}
+
+Build type of cmake output.
+
+Internally populates the `CMAKE_BUILD_TYPE` cmake flag.
+
+The default value is `Release`.
+
 #### `dontUseCmakeConfigure` {#dont-use-cmake-configure}
 
 When set to true, don't use the predefined `cmakeConfigurePhase`.
diff --git a/doc/redirects.json b/doc/redirects.json
index 0442248c3e3e..ee5554d17073 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2336,6 +2336,9 @@
   "cmake-build-dir": [
     "index.html#cmake-build-dir"
   ],
+  "cmake-build-type": [
+    "index.html#cmake-build-type"
+  ],
   "dont-use-cmake-configure": [
     "index.html#dont-use-cmake-configure"
   ],
