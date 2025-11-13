From: "Quinn Severs" <qsevers23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix release.jsons
Date: Thu, 13 Nov 2025 02:26:33 +0000
Message-ID: <461120.patch.0517809b95d0@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120/commits/0517809b95d026c2bcdd9337ab87d3271e44a4d0
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/10/release.json | 12 ++++++------
 pkgs/development/compilers/dotnet/8/release.json  |  6 +++---
 pkgs/development/compilers/dotnet/9/release.json  |  6 +++---
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10/release.json b/pkgs/development/compilers/dotnet/10/release.json
index eecc71464ee7..f22dbfbdc186 100644
--- a/pkgs/development/compilers/dotnet/10/release.json
+++ b/pkgs/development/compilers/dotnet/10/release.json
@@ -1,11 +1,11 @@
 {
   "release": "10.0.0",
   "channel": "10.0",
-  "tag": "v10.0.100-rc.2.25502.107",
-  "sdkVersion": "10.0.100-rc.2.25502.107",
-  "runtimeVersion": "10.0.0.25502.107",
-  "aspNetCoreVersion": "10.0.0.25502.107",
+  "tag": "v10.0.100",
+  "sdkVersion": "10.0.100",
+  "runtimeVersion": "10.0.0",
+  "aspNetCoreVersion": "10.0.0",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "89c8f6a112d37d2ea8b77821e56d170a1bccdc5a",
-  "officialBuildId": "20251002.7"
+  "sourceVersion": "b0f34d51fccc69fd334253924abd8d6853fad7aa",
+  "officialBuildId": "20251023.11"
 }
diff --git a/pkgs/development/compilers/dotnet/8/release.json b/pkgs/development/compilers/dotnet/8/release.json
index e05f0846004c..bd5ac428b206 100644
--- a/pkgs/development/compilers/dotnet/8/release.json
+++ b/pkgs/development/compilers/dotnet/8/release.json
@@ -1,10 +1,10 @@
 {
   "release": "8.0.22",
   "channel": "8.0",
-  "tag": "v8.0.416",
-  "sdkVersion": "8.0.416",
+  "tag": "v8.0.122",
+  "sdkVersion": "8.0.122",
   "runtimeVersion": "8.0.22",
   "aspNetCoreVersion": "8.0.22",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "eed318ae2d2a3b35d344b9ec73c361265a938310"
+  "sourceVersion": "e0cc6f889abcb72068cda168d9398cf3e037b5e7"
 }
diff --git a/pkgs/development/compilers/dotnet/9/release.json b/pkgs/development/compilers/dotnet/9/release.json
index 6e5596f419ce..7f288f18b148 100644
--- a/pkgs/development/compilers/dotnet/9/release.json
+++ b/pkgs/development/compilers/dotnet/9/release.json
@@ -1,10 +1,10 @@
 {
   "release": "9.0.11",
   "channel": "9.0",
-  "tag": "v9.0.111",
-  "sdkVersion": "9.0.111",
+  "tag": "v9.0.112",
+  "sdkVersion": "9.0.112",
   "runtimeVersion": "9.0.11",
   "aspNetCoreVersion": "9.0.11",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "838867fec3d758e34188af097f4f18a23c3800e8"
+  "sourceVersion": "191254d6485c508af3f6f8ff5f20e91fa63ee39c"
 }
