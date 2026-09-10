From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.8.1 -> 26.9.0
Date: Thu, 10 Sep 2026 03:45:39 +0000
Message-ID: <561801.patch.2b44460a5fce@nixpkgs.nixlore.dev>
In-Reply-To: <561801@nixpkgs.nixlore.dev>
References: <561801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561801/commits/2b44460a5fce4df45d29c7e889d84feaa735127e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 92 ++++++++++++------------
 pkgs/by-name/er/ersatztv/package.nix     |  4 +-
 2 files changed, 48 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index e62ca79b01f4..b378340cff5f 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Acornima",
-    "version": "1.6.2",
-    "hash": "sha256-gDsCbrtcu6rfbEz10iYOOrnfwo1oeH3/HBYmWGeNPVs="
+    "version": "1.7.0",
+    "hash": "sha256-RMdNhr9GinGYY4C3h78y/Go47NwpM5b9EFawu5Tb9AQ="
   },
   {
     "pname": "AdvancedStringBuilder",
@@ -16,13 +16,13 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.7.1",
-    "hash": "sha256-GH/AJ8aNoPixvsUIeTRvZH5T9rmQV+dk1QnpLBz/tGc="
+    "version": "1.7.2",
+    "hash": "sha256-1X13CsRhBZUnovpom/1x2uNYJwoNLQO7gLs/L3x1szw="
   },
   {
     "pname": "AngleSharp.Css",
-    "version": "1.0.1",
-    "hash": "sha256-xWopyn/8oPkEpc/puQehpDFCo9fbf4cfvG4tcchq09Y="
+    "version": "1.0.2",
+    "hash": "sha256-vfAKu0IE5hx5QJXMSB3lK2ds6poeDsse4rOOS2yAXmI="
   },
   {
     "pname": "Azure.Core",
@@ -66,8 +66,8 @@
   },
   {
     "pname": "CliWrap",
-    "version": "3.10.4",
-    "hash": "sha256-Imb2SFLSr0QZgM0A1jhtAhqdXU1tAEUd0xkdCMR/gYw="
+    "version": "3.10.5",
+    "hash": "sha256-KWHRr9d8Kga6YNDCiU6T71B9dSFIgbzS51huxprHUsY="
   },
   {
     "pname": "Dapper",
@@ -116,8 +116,8 @@
   },
   {
     "pname": "Elastic.Clients.Elasticsearch",
-    "version": "9.5.0",
-    "hash": "sha256-32zMUpjxBWzerJMmedytsjEnShK1gGw0gs7XdZCw/Kk="
+    "version": "9.5.2",
+    "hash": "sha256-/4ERADoshw2N2/i7mefTyGVOHOAxE7efVXZ3JRdiFfs="
   },
   {
     "pname": "Elastic.Esql",
@@ -186,13 +186,13 @@
   },
   {
     "pname": "Heron.MudCalendar",
-    "version": "4.0.1",
-    "hash": "sha256-QG/e3FuZxXzFLaQVyz+x+xXWEGwo02rgzT40+P1V2c0="
+    "version": "4.1.0",
+    "hash": "sha256-IP+Z2RTBXTXR7jaXGyzF+rLwMkkwyZuhMc0bAoNyZSY="
   },
   {
     "pname": "HtmlSanitizer",
-    "version": "9.2.995",
-    "hash": "sha256-6XRLtAMWgKM6+29SBZC5eknlMe7Xojc2+RpZjdOttis="
+    "version": "9.2.1039",
+    "hash": "sha256-QetNfjswzKEpL5gFco7k1C6eVztyhnahkn8IM8cmzrw="
   },
   {
     "pname": "Humanizer.Core",
@@ -211,8 +211,8 @@
   },
   {
     "pname": "Jint",
-    "version": "4.15.3",
-    "hash": "sha256-ptuJ+uzKd8MUj5Y5cQ9ZK7VtRQubtMy8s8mh6T2XlL0="
+    "version": "4.16.1",
+    "hash": "sha256-OyYrz16tL5UYi0vhWGlWAKgHslAPr+NuZYeTIdU5b9s="
   },
   {
     "pname": "Json.More.Net",
@@ -246,8 +246,8 @@
   },
   {
     "pname": "Lennox.NvEncSharp",
-    "version": "2.1.1",
-    "hash": "sha256-pqF65IQVlLunoTqWnhDb5iw1z0uMESF6NsoTpPSvII8="
+    "version": "2.2.0",
+    "hash": "sha256-MRhn0uFQcRMnjIiRc4VcGwkijxIhYBFE/u6SRnCehso="
   },
   {
     "pname": "Lucene.Net",
@@ -871,8 +871,8 @@
   },
   {
     "pname": "MudBlazor",
-    "version": "9.8.0",
-    "hash": "sha256-FmnU0KQsDpREbc367btuFh1CYvJWR5VfX2gxlgrFU5c="
+    "version": "9.9.0",
+    "hash": "sha256-LYQ8sCFza/uREGa0ojTgduwS7cRGZjVoOK47W5X+owI="
   },
   {
     "pname": "MySqlConnector",
@@ -986,38 +986,38 @@
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "7.0.0",
-    "hash": "sha256-133L7v/HbSx11YGQ2IWxLXdpAr8qXLHJS1L2IgaLh+c="
+    "version": "7.1.1",
+    "hash": "sha256-B3gsxbOzBMtknxfelPhzJBZegwze8UPAcX9TbnxwcS8="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "7.0.0",
-    "hash": "sha256-b/IoCw7UZs9WyZOMHZVvdec3j/za/maytofPfcEeef8="
+    "version": "7.1.1",
+    "hash": "sha256-2JHADwbOzCJJTGxm4uCdPxM/Rljy9+rfHyiNB3oVQEE="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "7.0.0",
-    "hash": "sha256-oRjAbg+IPGJwLkuhO2KZkfAxPW1UhpwHHq5LWtZuvts="
+    "version": "7.1.1",
+    "hash": "sha256-hjqQbFoDWk/2petfTFC5e5CE/eVQh1anQJpaIVypFF0="
   },
   {
     "pname": "Refit",
-    "version": "15.0.0",
-    "hash": "sha256-9BshnrHkon9Dv2yFm/GzvCyYxIzegL7Z4Nxn/RA6tEc="
+    "version": "15.2.0",
+    "hash": "sha256-WqldGF055IRY14g2/PGcpVI+2vvLAVS+lnUdVL/eUrs="
   },
   {
     "pname": "Refit.HttpClientFactory",
-    "version": "15.0.0",
-    "hash": "sha256-xl0W5t2B3+B7pmyuDGn/rhwmSMzsIauEbqnCjgYkrzE="
+    "version": "15.2.0",
+    "hash": "sha256-zRt4RMLkcQ71So2Ty0J+/Fru5owMlaa9mb6axnjyuGk="
   },
   {
     "pname": "Refit.Newtonsoft.Json",
-    "version": "15.0.0",
-    "hash": "sha256-sqeXO3+tiPLWug/XvlwkfQf0imul66iHYEaCgSYrxs8="
+    "version": "15.2.0",
+    "hash": "sha256-35XeoCoQ7h4MG7I+EY7aJvcCen8/+U6Yidao5foKlRo="
   },
   {
     "pname": "Refit.Xml",
-    "version": "15.0.0",
-    "hash": "sha256-JkQ/w2yFlTTCwR14gjeV0Cp4rqnlpkPbYrcXpEsz7IE="
+    "version": "15.2.0",
+    "hash": "sha256-0078wBZMm19Fu6znPBb/w2UJjij5GUVJbL9GamRhGJU="
   },
   {
     "pname": "RichTextKit.Stbear",
@@ -1026,13 +1026,13 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.16.18",
-    "hash": "sha256-jmBkpzfrM995RKC0GqzAA3AJnsAElc2EbhyDf2Neqpc="
+    "version": "2.17.2",
+    "hash": "sha256-0NxfPh+vVMCeG6a2GDVMkl63NNv34dvwCY8NzqUGtBA="
   },
   {
     "pname": "Scriban.Signed",
-    "version": "7.2.6",
-    "hash": "sha256-VD7uXnf8m5uR0Axu8SEjpWBdodsMwWC/uHmoD/LyDmo="
+    "version": "7.4.0",
+    "hash": "sha256-I58gKe6MH5SnhYWpYVZHOshxhU2tPhxrHuOGRn6/Qpg="
   },
   {
     "pname": "Serilog",
@@ -1116,8 +1116,8 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.151.1",
-    "hash": "sha256-LR/u8j8o5VhkythEn3tgq/XW2xqmHsB674N+ng6u5z4="
+    "version": "4.151.2",
+    "hash": "sha256-msrIlgk3XuxFh95FgsOWt8lfSn4O/xln4YutG08jgGs="
   },
   {
     "pname": "SkiaSharp.HarfBuzz",
@@ -1131,18 +1131,18 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.151.1",
-    "hash": "sha256-8zqhEf9CQc+MsDeXEB3vwOWq3rHWuwCAd3iFQ/uLApo="
+    "version": "4.151.2",
+    "hash": "sha256-Px2y8yD53Sjw+nKPu3JoaEemG2XRC+pbJduO4OQIR6M="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.151.1",
-    "hash": "sha256-nt58+/t4OynYqY99sjOxsQwDLJF88nD8Z+Wwj5DavdU="
+    "version": "4.151.2",
+    "hash": "sha256-5gTbSp9vS/2NvDi6wLhc7kJUuLgW8OJzP3xWqi27avk="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.151.1",
-    "hash": "sha256-pulHlVVEDtj9MO5zeEcBRFIYR66keeHv2IXzyAE/5Fg="
+    "version": "4.151.2",
+    "hash": "sha256-h/l6HAeuOwgubESrLZDAc7OpXLg37v5lbx2PD2VodW8="
   },
   {
     "pname": "SQLite",
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index a609876aea01..c62e5d686e1d 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.8.1";
+  version = "26.9.0";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-CRLYiMNpY7eEClWYqgEuFzo0LHA15UU3S6Umbggtkoc=";
+    sha256 = "sha256-oAHwC4IYVvfKRP7CgGYggA5J5jrry0iJXWZH7Oae3Es=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
