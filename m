From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] renode: 1.16.0 -> 1.16.1
Date: Tue, 31 Mar 2026 18:46:30 +0000
Message-ID: <505421.patch.bfb8bb68c74a@nixpkgs.nixlore.dev>
In-Reply-To: <505421@nixpkgs.nixlore.dev>
References: <505421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505421/commits/bfb8bb68c74aa8ce5395ad34262a12f5eaf8ca02
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Samuel Silva <samuel@ossystems.com.br>
---
 pkgs/by-name/re/renode/deps.json   | 25 +++++++++++++++++++++++++
 pkgs/by-name/re/renode/package.nix |  6 +++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode/deps.json b/pkgs/by-name/re/renode/deps.json
index 3ec3cdaf13f6..7dd406f27405 100644
--- a/pkgs/by-name/re/renode/deps.json
+++ b/pkgs/by-name/re/renode/deps.json
@@ -39,6 +39,31 @@
     "version": "3.24.24.95",
     "hash": "sha256-5THx4af5PghPnQxXdnsC+wtVcoslh+0636WkB1FaPYg="
   },
+  {
+    "pname": "GirCore.GLib-2.0",
+    "version": "0.7.0",
+    "hash": "sha256-u3jwn7fQONG4M4i4gX6glR1zKn2JNI05QieFf1Gsays="
+  },
+  {
+    "pname": "GirCore.GObject-2.0",
+    "version": "0.7.0",
+    "hash": "sha256-bmCHh0NyjG8YumCCI2zR8lrb6lhD6uF3MsA9tE1aWIA="
+  },
+  {
+    "pname": "GirCore.Gst-1.0",
+    "version": "0.7.0",
+    "hash": "sha256-XxUcFgzhtD1YKjP9vF1w/oloZOZRlBPH1AO0cAkoWvk="
+  },
+  {
+    "pname": "GirCore.GstApp-1.0",
+    "version": "0.7.0",
+    "hash": "sha256-uKSgmjZ4WwGxptKZKofcXMPa99UO1VHRX7OZdgqEs04="
+  },
+  {
+    "pname": "GirCore.GstBase-1.0",
+    "version": "0.7.0",
+    "hash": "sha256-WZC/W/zsRFixjoYb19PttEnKw422n7qZC+dnWLcgCb8="
+  },
   {
     "pname": "GLibSharp",
     "version": "3.24.24.95",
diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index acaab3a39f64..8bf600a1dfd4 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -58,13 +58,13 @@ let
 in
 buildDotnetModule rec {
   pname = "renode";
-  version = "1.16.0";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     owner = "renode";
     repo = "renode";
-    rev = "20ad06d9379997829df309c5724be94ba4effedd";
-    hash = "sha256-I/W3OAzHCN8rEIlDyBwI1ZDvKfHYYBDiqE9XkWHxo7o=";
+    rev = "d66b0c2aa3d420408eccecfd1d3bab0fd702a6db";
+    hash = "sha256-HQaMo3qsZvD4uBIsGzyKpTO7gaxjVvurI91pm1UXvjc=";
     fetchSubmodules = true;
   };
 
