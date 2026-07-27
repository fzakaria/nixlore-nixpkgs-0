From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: 7.24.1 -> 7.24.3
Date: Mon, 27 Jul 2026 09:39:17 +0000
Message-ID: <546225.patch.ae3e58cf0fda@nixpkgs.nixlore.dev>
In-Reply-To: <546225@nixpkgs.nixlore.dev>
References: <546225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546225/commits/ae3e58cf0fda58252f13a4fff970738dbe760ab1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/deps.json   | 12 ++++++------
 pkgs/by-name/v2/v2rayn/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/v2/v2rayn/deps.json b/pkgs/by-name/v2/v2rayn/deps.json
index f30b098d8027..09af6b3bb169 100644
--- a/pkgs/by-name/v2/v2rayn/deps.json
+++ b/pkgs/by-name/v2/v2rayn/deps.json
@@ -96,13 +96,13 @@
   },
   {
     "pname": "DialogHost.Avalonia",
-    "version": "0.12.2",
-    "hash": "sha256-5TYE2iosoba00U8GdCK6nKqOI7gOUZGBpo1XVqdwuLw="
+    "version": "0.12.3",
+    "hash": "sha256-n0ZL4JZttOG6fLQHd2uPsmgUUZzafL9cPYWIlpvNT4o="
   },
   {
     "pname": "Downloader",
-    "version": "5.9.4",
-    "hash": "sha256-SmtRs8nD1sHYARc6jF05f/fmtrg+6T7DAa9h26sorDE="
+    "version": "5.9.5",
+    "hash": "sha256-BK1zCLASa7MCn2WhZbMNo90TpMHWlgRqpE7+VM4dwf4="
   },
   {
     "pname": "DynamicData",
@@ -216,8 +216,8 @@
   },
   {
     "pname": "Repobot.SQLite.Unofficial",
-    "version": "3.53.3",
-    "hash": "sha256-ZY6v7neAiys8ZPgVku9gTM0RaYe/Cx8Ik6dH/eUFUGU="
+    "version": "3.53.3.10",
+    "hash": "sha256-oliqMA1sdGPcmm9R2DYZzjtkMC8AamkPFu53wx2Sx6g="
   },
   {
     "pname": "Semi.Avalonia",
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 162ccfb19d21..78c2e71c1697 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -26,13 +26,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "v2rayn";
-  version = "7.24.1";
+  version = "7.24.3";
 
   src = fetchFromGitHub {
     owner = "2dust";
     repo = "v2rayN";
     tag = finalAttrs.version;
-    hash = "sha256-d67a8oV+GnTUoTtYRV/Bf+OqvBg1TcDEIEEuM8EYfHo=";
+    hash = "sha256-0barNMY2kiUMmwxgp81+y9gASSAo/3zsNOdwECssF8Q=";
     fetchSubmodules = true;
   };
 
