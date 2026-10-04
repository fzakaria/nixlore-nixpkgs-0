From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naps2: 8.3.2 -> 8.5.1
Date: Sun, 04 Oct 2026 23:09:58 +0000
Message-ID: <570310.patch.6bb032eac8f2@nixpkgs.nixlore.dev>
In-Reply-To: <570310@nixpkgs.nixlore.dev>
References: <570310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570310/commits/6bb032eac8f20678a9de8e351903b840bc323e7a
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/cyanfish/naps2/releases/tag/v8.5.1
- https://github.com/cyanfish/naps2/releases/tag/v8.5.0
- https://github.com/cyanfish/naps2/releases/tag/v8.4.1
- https://github.com/cyanfish/naps2/releases/tag/v8.4.0
---
 pkgs/by-name/na/naps2/deps.json   | 17 +++++++++++------
 pkgs/by-name/na/naps2/package.nix |  4 ++--
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/na/naps2/deps.json b/pkgs/by-name/na/naps2/deps.json
index 103e954a0bec..aeff8faa27e3 100644
--- a/pkgs/by-name/na/naps2/deps.json
+++ b/pkgs/by-name/na/naps2/deps.json
@@ -31,13 +31,13 @@
   },
   {
     "pname": "Eto.Forms",
-    "version": "2.8.3",
-    "hash": "sha256-bxWYDbgfhc/tFwUVAt1K9bGiixo8o58plQxRnaJzYgM="
+    "version": "2.11.0",
+    "hash": "sha256-VxNpNQEiO73A6IKvOk5AAr10PXNP7HZiunXGz3ze43A="
   },
   {
     "pname": "Eto.Platform.Gtk",
-    "version": "2.8.3",
-    "hash": "sha256-U78xU1QwGpCEJTmAYZS5AQJU7d2SqISqZcZ10z0UYis="
+    "version": "2.11.0",
+    "hash": "sha256-9ST2LKb2h2mbsszeul1Cwl8H0ijlGQJ+C9OtZ8JwFIM="
   },
   {
     "pname": "GdkSharp",
@@ -194,6 +194,11 @@
     "version": "4.17.0",
     "hash": "sha256-I3iLnGiOuh0/f6Af0kTMmUDT7LX8hutIUXLi31jhCKU="
   },
+  {
+    "pname": "NAPS2.Jpeg.Binaries",
+    "version": "1.0.0",
+    "hash": "sha256-HEQJJ01hgzJYUT60oJQK6akQjVIgruUfKJF804HB4VU="
+  },
   {
     "pname": "NAPS2.Mdns",
     "version": "1.0.1",
@@ -211,8 +216,8 @@
   },
   {
     "pname": "NAPS2.PdfSharp",
-    "version": "1.0.1",
-    "hash": "sha256-HHBDTkCduzPNjwanQBvjjPP/A+kSFh0cyKVhCiXkoXQ="
+    "version": "1.0.2",
+    "hash": "sha256-z998Bf8dNkX6tuIPrajgSRExYEn6WI4cks0OAUdn1PE="
   },
   {
     "pname": "NAPS2.Tesseract.Binaries",
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 79a1d5b7b0bf..9b01438f9461 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -15,13 +15,13 @@
 
 buildDotnetModule rec {
   pname = "naps2";
-  version = "8.3.2";
+  version = "8.5.1";
 
   src = fetchFromGitHub {
     owner = "cyanfish";
     repo = "naps2";
     tag = "v${version}";
-    hash = "sha256-LGnrQc8/iO/uThiB2M9nx3dJHLXb6Kf3koByUIl7Uxk=";
+    hash = "sha256-oVgbz0MnvKpO59oVGxK2nKpJsWUbcN1rV4mqhawxIeg=";
   };
 
   patches = [
