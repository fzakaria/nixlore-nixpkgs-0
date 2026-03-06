From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 13.1.8 -> 13.2.1
Date: Fri, 06 Mar 2026 21:47:12 +0000
Message-ID: <497367.patch.9e1497810849@nixpkgs.nixlore.dev>
In-Reply-To: <497367@nixpkgs.nixlore.dev>
References: <497367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497367/commits/9e14978108496df8358d9f6cedba50ccf0d7211f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 12 ++++++------
 pkgs/by-name/li/libation/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index c6cc30639f09..aae1c886a45f 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AudibleApi",
-    "version": "10.1.2.1",
-    "hash": "sha256-DRI37m+uWOpmtq0+ivRfqzLFAqfYzQvyvi6GP7sCWpQ="
+    "version": "10.1.4.1",
+    "hash": "sha256-5sHQ7IwVTL+GsX0bp7H3imKxIAfngM9SiNC65hc3+8Y="
   },
   {
     "pname": "Avalonia",
@@ -151,8 +151,8 @@
   },
   {
     "pname": "Google.Protobuf",
-    "version": "3.33.4",
-    "hash": "sha256-0XlseTCX3deAoElf8gicq7ZEjql1NSGYaQwgtX1+BbY="
+    "version": "3.33.5",
+    "hash": "sha256-d0aye/ePsKvLCtt4b39q1o060Y/wCf2h5n8bQpq+ork="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -771,7 +771,7 @@
   },
   {
     "pname": "WebViewControlAvaloniaFree",
-    "version": "11.3.15",
-    "hash": "sha256-Bp93SS9iabK+nHzqDu/MP9L+zyvdgFKPVTLzNHR0oJE="
+    "version": "11.3.16",
+    "hash": "sha256-3Ibi3e7E6zTPS/hUQtsegCNsBd//o0p5pFkwHnUEYbs="
   }
 ]
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 07a3b15eff0b..8d6fe89aa473 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -15,13 +15,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "13.1.8";
+  version = "13.2.1";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-FDBUnGmMUuMrFvit/QgaZKF+X8u/vp/9muOpRYXFUW4=";
+    hash = "sha256-Zcl90RrcbRclUo/zUFOKVCe/q44urZhi3m4Lq2WnYSk=";
   };
 
   sourceRoot = "${src.name}/Source";
