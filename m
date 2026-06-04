From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: 2026.11 -> 2026.17
Date: Thu, 04 Jun 2026 03:06:31 +0000
Message-ID: <527827.patch.64c48d3a421e@nixpkgs.nixlore.dev>
In-Reply-To: <527827@nixpkgs.nixlore.dev>
References: <527827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527827/commits/64c48d3a421eb63da78066df6139ebf9ff4df621
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcegit/deps.json   | 104 ++++++++------------------
 pkgs/by-name/so/sourcegit/package.nix |   4 +-
 2 files changed, 34 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/so/sourcegit/deps.json b/pkgs/by-name/so/sourcegit/deps.json
index ea612ea08047..cfff9f8cec48 100644
--- a/pkgs/by-name/so/sourcegit/deps.json
+++ b/pkgs/by-name/so/sourcegit/deps.json
@@ -1,13 +1,8 @@
 [
   {
     "pname": "Avalonia",
-    "version": "11.3.13",
-    "hash": "sha256-9khLyFw6dk82UhmQoGf0R2HA5AmRyGA0pydM+unZ+ww="
-  },
-  {
-    "pname": "Avalonia",
-    "version": "11.3.15",
-    "hash": "sha256-6fhS6WGCHGw0jLloKmdE7BDilTPvoPwBZgwNT7p+GbM="
+    "version": "11.3.18",
+    "hash": "sha256-mHu0MYABExiXv8Hc1qAky30Gzv9ZCITPifg7I5okWJE="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -21,8 +16,8 @@
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.3.15",
-    "hash": "sha256-gvL+wVIT8K6LL2Uf2WJmhlOXO1EE8oo4O4aX6FiYLvg="
+    "version": "11.3.18",
+    "hash": "sha256-iPpsm6pPbUn4ZA7a5QdP9M2C2CkSXUlt2RYB1QzQUDs="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -31,68 +26,58 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.3.15",
-    "hash": "sha256-I5/WDxRBq7zKag/V62SgDEdsphqvenicAfUMr3FGbaY="
+    "version": "11.3.18",
+    "hash": "sha256-Ie+TpMEWqyDr6fM4nnL8du7Bmys0LujLNGjJV4MGnZs="
   },
   {
     "pname": "Avalonia.Diagnostics",
-    "version": "11.3.15",
-    "hash": "sha256-7kjJ6Oajamsrdbzpp4sHVEEWlO9utrjSb5LFtNfdGnA="
+    "version": "11.3.18",
+    "hash": "sha256-fyqYjDgri/IhYJYmnhbCfWV6gk1HB6H1AzTvozdml1k="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "11.3.15",
-    "hash": "sha256-vdgNOgZDGvTqg8SY39sqcb2jMZ6xW3c0YwrKG8XAIqg="
+    "version": "11.3.18",
+    "hash": "sha256-K/M/qzUaYhk5IMtD+t49jiM1PhmEjPWRkbrYyZFYjWw="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "11.3.15",
-    "hash": "sha256-+YHaPVp/CtCuEBy/3PxjpTM1POfP6I0mMJQStvr/zQM="
+    "version": "11.3.18",
+    "hash": "sha256-J2x0P4PN59RlOPzJ0vEr8Xkou1tB2Ykei3+sOuti3pg="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.3.15",
-    "hash": "sha256-zbSkAdgILVoN8+mfnd7wy9LAHW33nDxVgvPz/QKjAiM="
-  },
-  {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.13",
-    "hash": "sha256-HrT+dI3NLTVv5NpmhEb1ZVrXF4hgC0IkQ23VZVmw/qc="
+    "version": "11.3.18",
+    "hash": "sha256-+M8k73iqGfbKyc8JX2J2zWQ8RIvjL97tE0+cOhlH/+s="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.15",
-    "hash": "sha256-0up4wo1Mzg6cWCsUTjARFtRYBGrASa9CofEIjqOnEus="
-  },
-  {
-    "pname": "Avalonia.Skia",
-    "version": "11.0.0",
-    "hash": "sha256-A01nrs3Ij1eTo6tPmu7++T1K+Wo/H/9LvpeuOUGbQeU="
+    "version": "11.3.18",
+    "hash": "sha256-oJm/NI0W81vCPyp5fOTxersGYIl6DEX7Y4CjMpRdBfc="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.3.15",
-    "hash": "sha256-EB0DTwoH/W4JjRphNr61X4dSNZyBNxbKzJmCC+6ImOo="
+    "version": "11.3.18",
+    "hash": "sha256-yGcU5HMN+QGd9y+BKeiVDLJfyx2Vp+r3nTePTCrp/nI="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "11.3.15",
-    "hash": "sha256-xZOLcp4GOjsQNFuNgut69v19zxIUUtyh/mLy+s1kG5E="
+    "version": "11.3.18",
+    "hash": "sha256-QvdmGHJWtKWDGRuoeaa06jqn7/xSAHegypVa9WItgrc="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "11.3.15",
-    "hash": "sha256-D+x2e2hmP5gO4ch8LdahT/ehNB7lGmd7JJnMqyRY+9s="
+    "version": "11.3.18",
+    "hash": "sha256-nSzPCCcRXRqVd/WPFioW3P/MKRoef9bcQPh8Nce4B78="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "11.3.15",
-    "hash": "sha256-QbS7lyT4Wp8tecRDZ4ghTryzfELg4JoIoOzaaRTNWWQ="
+    "version": "11.3.18",
+    "hash": "sha256-X82q1+b9FvkY95rRS0j45S+fjyCOAuXlYZZybjBPgdM="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "11.3.15",
-    "hash": "sha256-vGSx23Ir5iuCUBa1h3G8nBmgWltjMDpRKKdkE5bCHhw="
+    "version": "11.3.18",
+    "hash": "sha256-sELW4UDWvuSg6dRJ+RCf+LpI+hBZ1K2YrX4MV6LhaWo="
   },
   {
     "pname": "Azure.AI.OpenAI",
@@ -114,11 +99,6 @@
     "version": "8.4.2",
     "hash": "sha256-jLS1vo6V+fHsJs80HYT77oJE6IEC68fIgkLpYODjWAU="
   },
-  {
-    "pname": "HarfBuzzSharp",
-    "version": "7.3.0.3",
-    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
-  },
   {
     "pname": "HarfBuzzSharp",
     "version": "8.3.1.1",
@@ -144,21 +124,6 @@
     "version": "8.3.1.1",
     "hash": "sha256-Um4iwLdz9XtaDSAsthNZdev6dMiy7OBoHOrorMrMYyo="
   },
-  {
-    "pname": "LiveChartsCore",
-    "version": "2.0.0",
-    "hash": "sha256-PZDNCp9wx7JjkV4z6FwAxEOzHT21zWqefW+RpVp5tpQ="
-  },
-  {
-    "pname": "LiveChartsCore.SkiaSharpView",
-    "version": "2.0.0",
-    "hash": "sha256-sZDLxn4hNdEaPyaFcDZwLk7WAJp7Zc6sPCIS70rpz8g="
-  },
-  {
-    "pname": "LiveChartsCore.SkiaSharpView.Avalonia",
-    "version": "2.0.0",
-    "hash": "sha256-LUW2zxJPIGPIdsy4tpofuDD3fUzp7bOC9U2BvZtGaXs="
-  },
   {
     "pname": "MicroCom.Runtime",
     "version": "0.11.0",
@@ -226,8 +191,8 @@
   },
   {
     "pname": "Onigwrap",
-    "version": "1.0.10",
-    "hash": "sha256-x1TJeOdANiWDdwgN+GsFznHMgPUnq/6iSN0BlIt0QJM="
+    "version": "1.0.11",
+    "hash": "sha256-GiBbZ8LCbe4Rk5xwJESKT86AZa3o+F4U+NrkudY0+AM="
   },
   {
     "pname": "OpenAI",
@@ -244,11 +209,6 @@
     "version": "2.88.9",
     "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
   },
-  {
-    "pname": "SkiaSharp.HarfBuzz",
-    "version": "2.88.9",
-    "hash": "sha256-JH8Jr25eftPfq0BztamvxfDcAZtnx/jLRj5DGCS5/G8="
-  },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
     "version": "2.88.9",
@@ -296,13 +256,13 @@
   },
   {
     "pname": "TextMateSharp",
-    "version": "2.0.2",
-    "hash": "sha256-u8D8zWJNdmzGRzumt0bRrRyrQCXEYiVC5wpNl6cL3WA="
+    "version": "2.0.4",
+    "hash": "sha256-6Bg2Iwnnm8wdM0zSo7G9ZJAtbZK4fGMBTb1ihDW6y7c="
   },
   {
     "pname": "TextMateSharp.Grammars",
-    "version": "2.0.2",
-    "hash": "sha256-DVmf3XRQiLzPBxtoeVYEU2RiD4VhxQwVwzL2S4gtUF4="
+    "version": "2.0.4",
+    "hash": "sha256-BXEazW/AlvnjqlDq/5H6YXG1W6xSwoeAqiDxjY9ImKI="
   },
   {
     "pname": "Tmds.DBus.Protocol",
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 1a5471773415..85cdb0d53a06 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -22,13 +22,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "sourcegit";
-  version = "2026.11";
+  version = "2026.17";
 
   src = fetchFromGitHub {
     owner = "sourcegit-scm";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tt0YgRnX7v2wqeK7/JiQiuRXIAB+pPy1yetfPlg5i9c=";
+    hash = "sha256-wpfbLrsM2lOHjEBXQKrCiRdEpDyZFfxEu3mEAj1He4o=";
     fetchSubmodules = true;
   };
 
