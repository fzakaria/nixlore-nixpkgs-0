From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: 7.25.6 -> 8.0.2
Date: Mon, 30 Nov 2026 19:28:32 +0000
Message-ID: <595747.patch.5895a57d7b6d@nixpkgs.nixlore.dev>
In-Reply-To: <595747@nixpkgs.nixlore.dev>
References: <595747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595747/commits/5895a57d7b6d6fec058b71568465113a140cfd68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/deps.json   | 201 ++++++++++++++---------------
 pkgs/by-name/v2/v2rayn/package.nix |   4 +-
 2 files changed, 100 insertions(+), 105 deletions(-)

diff --git a/pkgs/by-name/v2/v2rayn/deps.json b/pkgs/by-name/v2/v2rayn/deps.json
index 8ef97e1e7423..815650c19813 100644
--- a/pkgs/by-name/v2/v2rayn/deps.json
+++ b/pkgs/by-name/v2/v2rayn/deps.json
@@ -11,13 +11,13 @@
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.1",
-    "hash": "sha256-GTv2rouQKTrLcryoodYujka0YKSFJ/Xx8Y9ikHPZ130="
+    "version": "12.1.6",
+    "hash": "sha256-P8FfgJeG7pl5FiDF08JUUkh8tw1c2ZOT+FPk0kE2ElU="
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.2",
-    "hash": "sha256-mZh0FMY6w5kzRqhKhSAG35Y/+Dn5bRQFV+4x+IUNsI8="
+    "version": "12.2.0",
+    "hash": "sha256-lvoCi2MdH8n2STO+LBmV/wwkB93/0OEVq053YNmzd78="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -34,35 +34,40 @@
     "version": "11.3.2",
     "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
   },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
+  },
   {
     "pname": "Avalonia.Controls.DataGrid",
-    "version": "12.1.2",
-    "hash": "sha256-EKv+UnSScgONwbIY9NLTRHyGlK9QTCvXIT/bFP+13Go="
+    "version": "12.1.0",
+    "hash": "sha256-ivrjda3meZJMpoCglss5cYXxeldsR8li76tILwNQO/g="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.2",
-    "hash": "sha256-wsNZFYW6jH9D8fx54xwAEsbpjqGsxzwbGlj+MVf2ZHo="
+    "version": "12.2.0",
+    "hash": "sha256-OBgFy6J/8X/QYy+PEuNihgHL52lvYUzCvorwQzv39/w="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.2",
-    "hash": "sha256-Esxo2rYv/MSVmdWqY5nu1Vd4YcAr87mg4o56maQaaSs="
+    "version": "12.2.0",
+    "hash": "sha256-JKgxv+VZXxUrvOAdSQvSdNwXVN+ejFionNEM4o6WCzI="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.2",
-    "hash": "sha256-XMWyVgn3S5x9Z0fzffD2lSQvhJKMCjLDUlFizUqp4aQ="
+    "version": "12.2.0",
+    "hash": "sha256-HqjxYgR8zHIi5zRZ29uvSTx0On1rA0fR3wcVHD+WwRg="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.2",
-    "hash": "sha256-M2+qSEJk3MncUvFQmA5I5S+Vjf7o5aHnpgXqbbrVT2s="
+    "version": "12.2.0",
+    "hash": "sha256-57vmnYI8yBBXSuaW/wDO5bIigQnoaF8yYnQzeDx5cPo="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.2",
-    "hash": "sha256-46paePGddiQlQqvy6fg/QLmlKaV6B1tDbckd/pRYWMk="
+    "version": "12.2.0",
+    "hash": "sha256-zejf97A3CvGafzIyx7o+CFSHuXepfblS/zLft0JZyP4="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
@@ -71,28 +76,23 @@
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.0",
-    "hash": "sha256-PXrrCyFLIdrcEnNUz2ZzjFjs65hVaxEm5h/ux8tOo0k="
-  },
-  {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.2",
-    "hash": "sha256-IPuepoUzVR+llgU9CInvkrTYW00CVHdzewzE6QYcZV0="
+    "version": "12.2.0",
+    "hash": "sha256-dRVzI6VPugeUdNSqxw4Z8WL5xgIOpnPkT9enxoryL1M="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.2",
-    "hash": "sha256-K4vnkvwFFGdbPKzpfD+MCKbY3fmmCMroSzJanPVlI0A="
+    "version": "12.2.0",
+    "hash": "sha256-lQQyD67iyzhO2b14Kd8mbi7aFfdda39BfJDNQKVKMIo="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.2",
-    "hash": "sha256-vcVvzUkvG7ByiuTKuN0ZhrRZYyW8ynNIdVkHkLUZYII="
+    "version": "12.2.0",
+    "hash": "sha256-mlN6pW4Sozt5TY2Q6sLiZbilUOipbbFHNwqOWeA13Ak="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.2",
-    "hash": "sha256-lu2v/wUT7MGeCood/qfjizTrf8Bq1Nd/wpjcrrdMWOw="
+    "version": "12.2.0",
+    "hash": "sha256-1PXqD3f/eiseXiXMQlBS3HB4LEz/YrKXBqtP2j1HufQ="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -106,13 +106,13 @@
   },
   {
     "pname": "DialogHost.Avalonia",
-    "version": "0.12.3",
-    "hash": "sha256-n0ZL4JZttOG6fLQHd2uPsmgUUZzafL9cPYWIlpvNT4o="
+    "version": "0.12.4",
+    "hash": "sha256-i6UFL6VetqNtVHUjLSkWtWCAlglPMjYvZadpPNOjW8I="
   },
   {
     "pname": "Downloader",
-    "version": "5.9.8",
-    "hash": "sha256-AhKvplFqNDOtpUcnZWzxGIIGhexBgY+GWZtXbifHqus="
+    "version": "7.1.0",
+    "hash": "sha256-MQg7oDXCmazq6C1ykMRBiXtzoL+6p1OK4ibYNadgD7o="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -121,8 +121,8 @@
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "8.3.1.3",
-    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
+    "version": "8.3.1.5",
+    "hash": "sha256-a5W5zd7ANdCoWszRiinEIDisdxTTZqAESU3n8Lm2YVc="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.macOS",
@@ -141,8 +141,8 @@
   },
   {
     "pname": "IPNetwork2",
-    "version": "4.3.0",
-    "hash": "sha256-Bixit7xbh8eX4S8yjH4CLwpNgUsMiE+yRRrUNgAqrcg="
+    "version": "5.0.1",
+    "hash": "sha256-7QRReeoZ4H/t0uIUti7xjvBvL8fN63W4sDnqajlc0kY="
   },
   {
     "pname": "Irihi.Avalonia.Shared",
@@ -156,8 +156,8 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -191,88 +191,93 @@
   },
   {
     "pname": "NLog",
-    "version": "6.2.1",
-    "hash": "sha256-xKUn24ZEhMugwRTl8nbaPzjCBtElQXyZr7pBknwUkWc="
+    "version": "6.2.2",
+    "hash": "sha256-vYdy+wLPnBZFHUWphM0ysBYhwCNLAhkZI9+Ag9Y0Mm8="
+  },
+  {
+    "pname": "ProDataGrid",
+    "version": "12.2.0",
+    "hash": "sha256-w2xIsGLmtAjP7PBB+ij6LogX0/9cmyFR5OYjMtzXu1Y="
+  },
+  {
+    "pname": "ProDataGrid.FormulaEngine",
+    "version": "12.2.0",
+    "hash": "sha256-W95GPuSDPKxwQztPYEHHUbFEMjVfUl5TQZgiPOQq9HA="
+  },
+  {
+    "pname": "ProDataGrid.FormulaEngine.Excel",
+    "version": "12.2.0",
+    "hash": "sha256-k96AGwc5KQ8DP7DOVwbFRw+Q3KD16MS5OD5S28bCsD8="
   },
   {
     "pname": "QRCoder",
-    "version": "1.8.0",
-    "hash": "sha256-UvOeFFxUZ/bddmDs6IamiYGDIfgxybE/CSpPyy5DMxI="
+    "version": "1.9.0",
+    "hash": "sha256-VV9kfPLMXuedGumCPqVZy1Hnr2uPKqX69myxX1X9WeQ="
   },
   {
     "pname": "ReactiveUI",
-    "version": "24.3.0",
-    "hash": "sha256-2khl480kzl1oLkbBhZbtI9mNxfXsm9gIF+XATXGjMHk="
+    "version": "28.0.0",
+    "hash": "sha256-HFVRSc7Wgpzs7TvYibRBB3blzLoAHuyNZBbbfgr8o6s="
   },
   {
     "pname": "ReactiveUI.Avalonia",
-    "version": "12.1.2",
-    "hash": "sha256-YEyigACDOZbEb7QeKphpv7dCToll/dYE44WPqrcOCB4="
+    "version": "12.1.9",
+    "hash": "sha256-93+V8WgIVRX7q2YcuGKZGbK1H/FRY7DW2fRsLJLpZ3I="
   },
   {
-    "pname": "ReactiveUI.Core",
-    "version": "24.3.0",
-    "hash": "sha256-MmrEtyQ/abuatVNdiXbsS85t8B2tNUOd7lyodSav4A8="
+    "pname": "ReactiveUI.Binding",
+    "version": "12.1.0",
+    "hash": "sha256-4JUNQWdOmxPyWWKXLH9hWdXncWPYOU4lProf24Afdmw="
   },
   {
-    "pname": "ReactiveUI.Disposables",
-    "version": "7.1.0",
-    "hash": "sha256-kJCbzrNwkrYHfVMMlDr0mnxlgs48JHnxKNtOzx583t8="
+    "pname": "ReactiveUI.Binding.Avalonia",
+    "version": "12.1.0",
+    "hash": "sha256-8UMRlOQSXqAjb2BmY/2xC7oVE8oA8A5TXFDf06TKx+8="
   },
   {
-    "pname": "ReactiveUI.Disposables",
-    "version": "7.4.0",
-    "hash": "sha256-EOEOcGHhoIIlu0cyRFdcJicD6/cO5TXY9FzXlDWs39Y="
+    "pname": "ReactiveUI.Core",
+    "version": "28.0.0",
+    "hash": "sha256-Fiweaj1ZDV8Y3tC7y4btcfMdr//UwVP+eOUcMgCjYrs="
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "8.2.0",
-    "hash": "sha256-olmyT323D8ofetv+hEQsbWpZFR9cyYxD4QsCnqNmtmI="
+    "version": "10.0.0",
+    "hash": "sha256-4iITJ7GWgvvPtQEqA7YvX4y8HA7dU4ghRUUt2YUMOsY="
   },
   {
-    "pname": "ReactiveUI.Primitives",
-    "version": "7.4.0",
-    "hash": "sha256-Ohj8xPSfE3KKMKhtXM/0qs5/jz6QprtYTM+1nB/Xjc4="
+    "pname": "ReactiveUI.Disposables",
+    "version": "10.2.3",
+    "hash": "sha256-8M68UsPzbfvyyowGEBsdTUH5Ys9Fsn6U4jyMa/i7yA0="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "8.2.0",
-    "hash": "sha256-pUsxPdceRbO6kme3SUQ+uyIsEsDg+QPFhtJQcU67U+s="
+    "version": "10.2.3",
+    "hash": "sha256-ZX2OAYso5avJPSd1XUpMQ+c8OyA0BV7XkEbFdqyfq+s="
   },
   {
     "pname": "ReactiveUI.Primitives.Avalonia",
-    "version": "7.4.0",
-    "hash": "sha256-LzlF3b+5wvp4oCAVCWwLTNr5+lI0Hg6qa4c757Ec06k="
-  },
-  {
-    "pname": "ReactiveUI.Primitives.Core",
-    "version": "7.4.0",
-    "hash": "sha256-F4WW6j+jRC645mKp+UNGpDTUhw8g3HwLY0P3bhGWeBw="
+    "version": "10.2.3",
+    "hash": "sha256-hlL0oBZyLppZRqg041ZtoBexpf5r7Ejz+3DYisBLzjo="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "8.2.0",
-    "hash": "sha256-rT0VOhio4/as2z0hmbnbdno/oTrPLsyAOaOWxI90eQ0="
+    "version": "10.2.3",
+    "hash": "sha256-d1OvfMbaRy3MrVu8bBqvrR7HImg4rbkqhO1gvCVXuKE="
   },
   {
     "pname": "ReactiveUI.SourceGenerators",
-    "version": "3.2.0",
-    "hash": "sha256-QHjOjNSxZG+16xcie7uO4Uf+9QJlYdaecEx1oQOrtH0="
-  },
-  {
-    "pname": "ReactiveUI.SourceGenerators.Analyzers.CodeFixes",
-    "version": "3.2.0",
-    "hash": "sha256-9JNs03x9xCchfY44XZYBW9EFHno3d4FVpXexpnf5P1w="
+    "version": "7.1.0",
+    "hash": "sha256-wu+/DS/bw72q4KG3GII211vfvBF67prg3vAQyYpbXyQ="
   },
   {
     "pname": "Repobot.SQLite.Unofficial",
-    "version": "3.53.4.1",
-    "hash": "sha256-uwdbTPGJm77zskpRYhB70FiKvOeQbcO4gD9G7Np9iUg="
+    "version": "3.54.1",
+    "hash": "sha256-qazxMYIbT5POAQC69e6AUyHQ+HJLCT+uHmpz10IZ3mg="
   },
   {
     "pname": "Semi.Avalonia",
-    "version": "12.1.0.1",
-    "hash": "sha256-EhraFSkS4tPoVSz1BE/Jhb/IJtQvJcdqED8emsrI9YY="
+    "version": "12.1.0.2",
+    "hash": "sha256-2zmokwycCNS3bWdYM6ns+//s10YtzGQSDV8ijF9m6K0="
   },
   {
     "pname": "Semi.Avalonia.AvaloniaEdit",
@@ -281,8 +286,8 @@
   },
   {
     "pname": "Semi.Avalonia.DataGrid",
-    "version": "12.1.0.1",
-    "hash": "sha256-N/M6G15SwRiHwnYpUs7J971SF/AS8+i3087NZOHySpY="
+    "version": "12.1.0.2",
+    "hash": "sha256-tNAEXAM2Z53yc3VJ0Yqt/KFA5provMCzxy2MwMQS0CQ="
   },
   {
     "pname": "SkiaSharp",
@@ -326,23 +331,23 @@
   },
   {
     "pname": "Splat",
-    "version": "21.0.0",
-    "hash": "sha256-gTP/N1Hnvjyoah+z9CdOWpyZh4Dd2Knw/yEmVe8dhq8="
+    "version": "22.0.1",
+    "hash": "sha256-ZPx8h8EobkY1k2sLx6R4lkvG2jnfBdrmwMlp8tMum5s="
   },
   {
     "pname": "Splat.Builder",
-    "version": "21.0.0",
-    "hash": "sha256-UC9spqAuxUQuTO9sZmVfidBxjcTvabz+UyNR5MrrtEg="
+    "version": "22.0.1",
+    "hash": "sha256-xU+HH9csKSNTuJaNsKWFys40qslIWUM5yp0yuhvKxWU="
   },
   {
     "pname": "Splat.Core",
-    "version": "21.0.0",
-    "hash": "sha256-GqdOIOTTSUvM7Oo1tZoR0KNXj8tJc5q6LvMJZVY8jIM="
+    "version": "22.0.1",
+    "hash": "sha256-Tt+thCN+RZG3xqSqi/uMHsIeeZmpVXNh+h1jTtMR4ac="
   },
   {
     "pname": "Splat.Logging",
-    "version": "21.0.0",
-    "hash": "sha256-8MUjMugSQOZmZIwpHkd2MZy9zClpLRd3mSSiybiBGNw="
+    "version": "22.0.1",
+    "hash": "sha256-e7+v1rSQVYfp6Ri+8pBT4Z1AcQTemtgwfgOn4hwOdE0="
   },
   {
     "pname": "sqlite-net-e",
@@ -364,21 +369,11 @@
     "version": "3.0.3",
     "hash": "sha256-brVPu6YEBbKtfKrf5PV8sDZZsmlZFgL5Kse6FP01uF0="
   },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "6.0.0",
-    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
-  },
   {
     "pname": "System.Drawing.Common",
     "version": "6.0.0",
     "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
   },
-  {
-    "pname": "TaskScheduler",
-    "version": "2.12.2",
-    "hash": "sha256-05yC1ufzZrRQU8PxG1EvDsAh0aD8+f4Cg0eLLt0Ljdk="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.94.1",
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 3b579d24a906..2f1622a306b9 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -26,13 +26,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "v2rayn";
-  version = "7.25.6";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "2dust";
     repo = "v2rayN";
     tag = finalAttrs.version;
-    hash = "sha256-EsljyeXE1UwGjV6tL8+d8lbZYktnzkzpQkkeuGt9HDg=";
+    hash = "sha256-gTN4Lumpjn0me5sFNKLC74jIfJzI3Q1vS6jQia5Nu10=";
     fetchSubmodules = true;
   };
 
