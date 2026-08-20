From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwin-x11: restore dependency specification
Date: Thu, 20 Aug 2026 17:40:43 +0000
Message-ID: <554760.patch.a2c9218677d0@nixpkgs.nixlore.dev>
In-Reply-To: <554760@nixpkgs.nixlore.dev>
References: <554760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554760/commits/a2c9218677d081a6d0100af56fb761aebf1bfb7d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lost in the metadata update. Fixes #554754.
---
 pkgs/kde/generated/dependencies.json | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 72fd74aa4cbd..ca3949f3198d 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -4372,6 +4372,43 @@
       "wayland",
       "wayland-protocols"
     ],
+    "kwin-x11": [
+      "aurorae",
+      "breeze",
+      "breeze-icons",
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
+      "kconfigwidgets",
+      "kcoreaddons",
+      "kcrash",
+      "kdeclarative",
+      "kdecoration",
+      "kdoctools",
+      "kglobalaccel",
+      "kglobalacceld",
+      "ki18n",
+      "kidletime",
+      "kirigami",
+      "knewstuff",
+      "knighttime",
+      "knotifications",
+      "kpackage",
+      "kscreenlocker",
+      "kservice",
+      "ksvg",
+      "kwayland",
+      "kwidgetsaddons",
+      "kwindowsystem",
+      "kxmlgui",
+      "libplasma",
+      "libqaccessibilityclient",
+      "plasma-activities",
+      "plasma-wayland-protocols",
+      "plasma-workspace",
+      "wayland",
+      "wayland-protocols"
+    ],
     "kwin-zones": [
       "extra-cmake-modules",
       "kconfig",
