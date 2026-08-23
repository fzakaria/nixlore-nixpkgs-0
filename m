From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: restore metadata for more due-to-be-deleted X11 stuff
Date: Sun, 23 Aug 2026 09:25:45 +0000
Message-ID: <555692.patch.9cd72d039372@nixpkgs.nixlore.dev>
In-Reply-To: <555692@nixpkgs.nixlore.dev>
References: <555692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555692/commits/9cd72d039372c1dd870b828112461ed517c8d70c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #555504.
---
 pkgs/kde/generated/dependencies.json | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index ca3949f3198d..172a745d64ad 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -2305,6 +2305,14 @@
       "kxmlgui",
       "libkdegames"
     ],
+    "kgamma": [
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
+      "kconfigwidgets",
+      "kdoctools",
+      "ki18n"
+    ],
     "kgeography": [
       "extra-cmake-modules",
       "kconfigwidgets",
@@ -6438,6 +6446,23 @@
       "mauikit-accounts",
       "mauikit-filebrowsing"
     ],
+    "wacomtablet": [
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
+      "kcoreaddons",
+      "kdbusaddons",
+      "kdoctools",
+      "kglobalaccel",
+      "ki18n",
+      "kio",
+      "knotifications",
+      "kwidgetsaddons",
+      "kwindowsystem",
+      "kxmlgui",
+      "libplasma",
+      "plasma5support"
+    ],
     "washipad": [
       "extra-cmake-modules",
       "kcoreaddons",
