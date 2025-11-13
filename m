From: "Quinn Severs" <qsevers23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] update release.jsons
Date: Thu, 13 Nov 2025 02:26:32 +0000
Message-ID: <461120.patch.e7e345a57792@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120/commits/e7e345a57792a703b338b3ea8da90cc4c02bbf49
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/10/release.json |  6 +++---
 pkgs/development/compilers/dotnet/8/release.json  | 10 +++++-----
 pkgs/development/compilers/dotnet/9/release.json  |  6 +++---
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10/release.json b/pkgs/development/compilers/dotnet/10/release.json
index b0ffc0d08a48..eecc71464ee7 100644
--- a/pkgs/development/compilers/dotnet/10/release.json
+++ b/pkgs/development/compilers/dotnet/10/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "10.0.0-rc.2",
+  "release": "10.0.0",
   "channel": "10.0",
   "tag": "v10.0.100-rc.2.25502.107",
   "sdkVersion": "10.0.100-rc.2.25502.107",
-  "runtimeVersion": "10.0.0-rc.2.25502.107",
-  "aspNetCoreVersion": "10.0.0-rc.2.25502.107",
+  "runtimeVersion": "10.0.0.25502.107",
+  "aspNetCoreVersion": "10.0.0.25502.107",
   "sourceRepository": "https://github.com/dotnet/dotnet",
   "sourceVersion": "89c8f6a112d37d2ea8b77821e56d170a1bccdc5a",
   "officialBuildId": "20251002.7"
diff --git a/pkgs/development/compilers/dotnet/8/release.json b/pkgs/development/compilers/dotnet/8/release.json
index 9ed73aa5df9b..e05f0846004c 100644
--- a/pkgs/development/compilers/dotnet/8/release.json
+++ b/pkgs/development/compilers/dotnet/8/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "8.0.21",
+  "release": "8.0.22",
   "channel": "8.0",
-  "tag": "v8.0.121",
-  "sdkVersion": "8.0.121",
-  "runtimeVersion": "8.0.21",
-  "aspNetCoreVersion": "8.0.21",
+  "tag": "v8.0.416",
+  "sdkVersion": "8.0.416",
+  "runtimeVersion": "8.0.22",
+  "aspNetCoreVersion": "8.0.22",
   "sourceRepository": "https://github.com/dotnet/dotnet",
   "sourceVersion": "eed318ae2d2a3b35d344b9ec73c361265a938310"
 }
diff --git a/pkgs/development/compilers/dotnet/9/release.json b/pkgs/development/compilers/dotnet/9/release.json
index 8980b12a6537..6e5596f419ce 100644
--- a/pkgs/development/compilers/dotnet/9/release.json
+++ b/pkgs/development/compilers/dotnet/9/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "9.0.10",
+  "release": "9.0.11",
   "channel": "9.0",
   "tag": "v9.0.111",
   "sdkVersion": "9.0.111",
-  "runtimeVersion": "9.0.10",
-  "aspNetCoreVersion": "9.0.10",
+  "runtimeVersion": "9.0.11",
+  "aspNetCoreVersion": "9.0.11",
   "sourceRepository": "https://github.com/dotnet/dotnet",
   "sourceVersion": "838867fec3d758e34188af097f4f18a23c3800e8"
 }
