From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: 2026.17 -> 2026.18
Date: Sun, 23 Aug 2026 16:16:38 +0000
Message-ID: <555786.patch.a42e91e2ed37@nixpkgs.nixlore.dev>
In-Reply-To: <555786@nixpkgs.nixlore.dev>
References: <555786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555786/commits/a42e91e2ed37ba08d6c785fab1c334d1d0cb6cce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcegit/deps.json   | 54 ++++++++++++++++-----------
 pkgs/by-name/so/sourcegit/package.nix |  4 +-
 2 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/so/sourcegit/deps.json b/pkgs/by-name/so/sourcegit/deps.json
index cfff9f8cec48..13659339b418 100644
--- a/pkgs/by-name/so/sourcegit/deps.json
+++ b/pkgs/by-name/so/sourcegit/deps.json
@@ -4,6 +4,11 @@
     "version": "11.3.18",
     "hash": "sha256-mHu0MYABExiXv8Hc1qAky30Gzv9ZCITPifg7I5okWJE="
   },
+  {
+    "pname": "Avalonia",
+    "version": "11.3.20",
+    "hash": "sha256-wxZMHdd1586ITBN8mGmG6vicsjPbkj5MQ8WPr9bKXTg="
+  },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
     "version": "2.1.25547.20250602",
@@ -16,8 +21,8 @@
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.3.18",
-    "hash": "sha256-iPpsm6pPbUn4ZA7a5QdP9M2C2CkSXUlt2RYB1QzQUDs="
+    "version": "11.3.20",
+    "hash": "sha256-hK1rHUO+n5v5GsHC91LTBAiWJ/oFuYdP1XGskEF6w8E="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -26,58 +31,63 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.3.18",
-    "hash": "sha256-Ie+TpMEWqyDr6fM4nnL8du7Bmys0LujLNGjJV4MGnZs="
+    "version": "11.3.20",
+    "hash": "sha256-fa3Zo1m701V/eSkk3d4mXZZCl0bNrMuQwvfGKiW1ORo="
   },
   {
     "pname": "Avalonia.Diagnostics",
-    "version": "11.3.18",
-    "hash": "sha256-fyqYjDgri/IhYJYmnhbCfWV6gk1HB6H1AzTvozdml1k="
+    "version": "11.3.20",
+    "hash": "sha256-xl2HEVrDAhGmVeM05b1ysH33z8QqNHdtRkRE3ZPDbkk="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "11.3.18",
-    "hash": "sha256-K/M/qzUaYhk5IMtD+t49jiM1PhmEjPWRkbrYyZFYjWw="
+    "version": "11.3.20",
+    "hash": "sha256-qqaBAMV8kMPETXyAQpWLFgdZ1IwxtTziBPEvwsxY77M="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "11.3.18",
-    "hash": "sha256-J2x0P4PN59RlOPzJ0vEr8Xkou1tB2Ykei3+sOuti3pg="
+    "version": "11.3.20",
+    "hash": "sha256-oMsRvp4l3zZmKad4MfVMw8Tf7vxFjcqzxNzEFvY4KV0="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.3.18",
-    "hash": "sha256-+M8k73iqGfbKyc8JX2J2zWQ8RIvjL97tE0+cOhlH/+s="
+    "version": "11.3.20",
+    "hash": "sha256-9PLpnqtPWf/6NrFqNW2YuWpHshPkvd7P2aSJpGQaVaE="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
     "version": "11.3.18",
     "hash": "sha256-oJm/NI0W81vCPyp5fOTxersGYIl6DEX7Y4CjMpRdBfc="
   },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.3.20",
+    "hash": "sha256-ciwSNEcZIB7IiaqlPv9owqLNz6o0sHds4ef+vi43gQ0="
+  },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.3.18",
-    "hash": "sha256-yGcU5HMN+QGd9y+BKeiVDLJfyx2Vp+r3nTePTCrp/nI="
+    "version": "11.3.20",
+    "hash": "sha256-7O7RJVAh1peN0OgVu1Wxltd5O1oIffXBdf1IiL2RS5w="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "11.3.18",
-    "hash": "sha256-QvdmGHJWtKWDGRuoeaa06jqn7/xSAHegypVa9WItgrc="
+    "version": "11.3.20",
+    "hash": "sha256-/QAl06y7XMtIdjdBueVMjCVZ1O7ILQKannfe7NKA9Co="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "11.3.18",
-    "hash": "sha256-nSzPCCcRXRqVd/WPFioW3P/MKRoef9bcQPh8Nce4B78="
+    "version": "11.3.20",
+    "hash": "sha256-+8SgEA1kO/zpcy6yyhY8Tbd2Gtk6qaQ7ftjVdOC8scc="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "11.3.18",
-    "hash": "sha256-X82q1+b9FvkY95rRS0j45S+fjyCOAuXlYZZybjBPgdM="
+    "version": "11.3.20",
+    "hash": "sha256-B1tIGSLnvKLTIvrAyONSMkxx5spduTIz2R0JpqVxRKo="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "11.3.18",
-    "hash": "sha256-sELW4UDWvuSg6dRJ+RCf+LpI+hBZ1K2YrX4MV6LhaWo="
+    "version": "11.3.20",
+    "hash": "sha256-Rq3Xm9wMH1XdVTz7K1z6XWFg/8DuyrLDiepRhNVH7lE="
   },
   {
     "pname": "Azure.AI.OpenAI",
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 85cdb0d53a06..3b3aaf6da5f2 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -22,13 +22,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "sourcegit";
-  version = "2026.17";
+  version = "2026.18";
 
   src = fetchFromGitHub {
     owner = "sourcegit-scm";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wpfbLrsM2lOHjEBXQKrCiRdEpDyZFfxEu3mEAj1He4o=";
+    hash = "sha256-eDquAmIE9cbEpGhXBPWeuldyQ1/UltA0Np8XTQ0Qcdc=";
     fetchSubmodules = true;
   };
 
