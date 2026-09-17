From: "thegrayarea" <tga@the.smallinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 14.2.0 -> 14.2.2
Date: Thu, 17 Sep 2026 01:41:47 +0000
Message-ID: <564071.patch.9c7b6a15ab86@nixpkgs.nixlore.dev>
In-Reply-To: <564071@nixpkgs.nixlore.dev>
References: <564071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564071/commits/9c7b6a15ab86f041aae6fd831a3eab3846805af7
X-GitHub-Login: tgarea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 12 ++++++------
 pkgs/by-name/li/libation/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index a0a71d263c1c..e34232e3263f 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AudibleApi",
-    "version": "14.1.0",
-    "hash": "sha256-F5cc22t2pPKzVuTgtucwqYiuW3OHGiuB5DiAw5P3q1A="
+    "version": "14.1.2",
+    "hash": "sha256-eKBIjV1K2iaDt29ioY2NmLs7bv8JbUCxe4EtF4+eYqw="
   },
   {
     "pname": "Avalonia",
@@ -136,13 +136,13 @@
   },
   {
     "pname": "Dinah.Core",
-    "version": "11.0.0.1",
-    "hash": "sha256-Gx2t4FJYHgjf99jQ0W7f7MiWW+PhnO2rnOcqNZS4aLc="
+    "version": "11.0.1.1",
+    "hash": "sha256-gsr1DSNh/wOYaW3CgJZDFEjFDEc30XwKr3WoG4WQYUM="
   },
   {
     "pname": "Dinah.EntityFrameworkCore",
-    "version": "11.0.0.1",
-    "hash": "sha256-lQoLY2rXypMS6C2LBHTVYjIyfK395guFG0ln5ylUhW0="
+    "version": "11.0.1.1",
+    "hash": "sha256-wbqRL1dPobNmTTxfHFdqK6cX6QTsRZUDvDXtk1ikMNo="
   },
   {
     "pname": "DocumentFormat.OpenXml",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 43e975a97966..9484bb687334 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -17,13 +17,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "14.2.0";
+  version = "14.2.2";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-uTVKxMaYhcqWHSx21OIPqX2cIvfnEGiUKk4X1vfAF5s=";
+    hash = "sha256-IP3q8n5Bt3fjujkkFfUa3KhM8O5KA5AVAQJkPbwTHvg=";
   };
 
   sourceRoot = "${src.name}/Source";
