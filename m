From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bicep: 0.47.16 -> 0.48.1
Date: Wed, 14 Oct 2026 12:22:05 +0000
Message-ID: <573991.patch.ab0a1727379e@nixpkgs.nixlore.dev>
In-Reply-To: <573991@nixpkgs.nixlore.dev>
References: <573991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573991/commits/ab0a1727379e45e7f15e40edada8c7d8126c5e7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicep/deps.json   | 505 ++++++++++++++++--------------
 pkgs/by-name/bi/bicep/package.nix |   4 +-
 2 files changed, 277 insertions(+), 232 deletions(-)

diff --git a/pkgs/by-name/bi/bicep/deps.json b/pkgs/by-name/bi/bicep/deps.json
index fa7c74271d0d..7cae086d33cb 100644
--- a/pkgs/by-name/bi/bicep/deps.json
+++ b/pkgs/by-name/bi/bicep/deps.json
@@ -6,13 +6,13 @@
   },
   {
     "pname": "Azure.Bicep.Types",
-    "version": "0.6.129",
-    "hash": "sha256-V32hZ7GIO8+B+vPf7g+OPrPIKqW15wa0SmOwB3TlIxw="
+    "version": "0.6.144",
+    "hash": "sha256-6Re/tIFOYSCRLD308U9bB+2VrzGm+RaNIfTE9aCNcSU="
   },
   {
     "pname": "Azure.Bicep.Types.Az",
-    "version": "0.2.911",
-    "hash": "sha256-NjJcEtGboULkyuwbDqbzPG9/V8e+h0L030X88G7v1Sc="
+    "version": "0.2.940",
+    "hash": "sha256-Ygds68QSlMFplvsYXUeoVK1nA7Hc/I/6Lx/AnKYsLXo="
   },
   {
     "pname": "Azure.Bicep.Types.K8s",
@@ -56,28 +56,28 @@
   },
   {
     "pname": "Azure.Deployments.Core",
-    "version": "1.683.0",
-    "hash": "sha256-dLoxcIAIKV4KNCKj7ELq9AFAMwQ6eFz//h+p+B2pPn0="
+    "version": "1.765.0",
+    "hash": "sha256-RxOWtX69gTU6W8gsAu2n+xWV3f44yMXG7/HOoR0liG0="
   },
   {
     "pname": "Azure.Deployments.DiffEngine",
-    "version": "1.683.0",
-    "hash": "sha256-+EayTm7ebsyXZC/0Fnb29j45XbFZHjj9EVfmUouhdr8="
+    "version": "1.765.0",
+    "hash": "sha256-7y2iem2clSkBSeuNs9C9TOBPXckVRWvChXPNieeMK7k="
   },
   {
     "pname": "Azure.Deployments.Engine",
-    "version": "1.683.0",
-    "hash": "sha256-qPrwc0YLv/58F1vOAo4FqPXTz1uCA+4aGuh3yNcOIFU="
+    "version": "1.765.0",
+    "hash": "sha256-+BYpxThppueRBNhN0j1YOUxJ485OVXIZVd6LvzdhZOc="
   },
   {
     "pname": "Azure.Deployments.Expression",
-    "version": "1.683.0",
-    "hash": "sha256-7xA1kNli7qXGkd/fuqGUDMpaVpJzueS5v+L1pcCEb6U="
+    "version": "1.765.0",
+    "hash": "sha256-pXOy4dSif4phshq9y/iCP11qpdeMq7ypf0lS3S9HjtU="
   },
   {
     "pname": "Azure.Deployments.Extensibility",
-    "version": "1.683.0",
-    "hash": "sha256-HoPx0ifJzJLandDRswDD9a4aBTbJCbyyv5P0VW7kC2c="
+    "version": "1.765.0",
+    "hash": "sha256-aTsquTEL/ancXtAsp2BAG7kuYPJOGGO/+bfSCmMcGN4="
   },
   {
     "pname": "Azure.Deployments.Extensibility.Core",
@@ -101,8 +101,8 @@
   },
   {
     "pname": "Azure.Deployments.Templates",
-    "version": "1.683.0",
-    "hash": "sha256-dAcr7ARIUB+YzWnhWui2xeexfk+nxIizKTby6oi07EY="
+    "version": "1.765.0",
+    "hash": "sha256-XjQ/WOdAlAQx78RwRn1ycnXj+WJeJ/mNaqwAiLSeii4="
   },
   {
     "pname": "Azure.Identity",
@@ -151,23 +151,23 @@
   },
   {
     "pname": "Google.Protobuf",
-    "version": "3.35.1",
-    "hash": "sha256-a6UViZFeNkDh/904SGPdDXPwymqKrFkeyBxCxqPuVc4="
+    "version": "3.36.1",
+    "hash": "sha256-5ZnaMCRL/KtObOunxlRmjjN7WGzQyhLLpIJscQNpUgE="
   },
   {
     "pname": "Grpc.Core.Api",
-    "version": "2.76.0",
-    "hash": "sha256-D9VcNjAdM3DPF6uC6hrsiJJsN7UR6uveR4XjOBRbQF4="
+    "version": "2.83.0",
+    "hash": "sha256-rza6+/VO+stTq94v847+vsToReqkvcWsoemnESJ4izw="
   },
   {
     "pname": "Grpc.Net.Client",
-    "version": "2.76.0",
-    "hash": "sha256-RsLGIugqRv5PUhG/SMUdXAYsPgZf/gPhvIfl5rBxsm0="
+    "version": "2.83.0",
+    "hash": "sha256-icY72lmCIXgWBzpFSnx/0G43bu04tMsDLGBlP3vjnJ8="
   },
   {
     "pname": "Grpc.Net.Common",
-    "version": "2.76.0",
-    "hash": "sha256-TSoNOvUMRksy2Bz/VG3J5k76SnNaZUAHyknUKQy9Etc="
+    "version": "2.83.0",
+    "hash": "sha256-otllQvXwGdFGrGt1M/hp2iIWPLjbbPKw6dqNAkQ7Bec="
   },
   {
     "pname": "Grpc.Tools",
@@ -206,8 +206,8 @@
   },
   {
     "pname": "JsonDiffPatch.Net",
-    "version": "2.3.0",
-    "hash": "sha256-bnTRsBaBi8wBxMi2stp7NZ+kLYUr2+WbqWhfGIVqnb4="
+    "version": "2.5.0",
+    "hash": "sha256-VNGCVAdqpWtDzNZW9N8Dcyqgx3Zy4XV4aREnQbI5gyA="
   },
   {
     "pname": "JsonPatch.Net",
@@ -279,11 +279,6 @@
     "version": "10.0.3",
     "hash": "sha256-+wTcmczUD1qSnnWZ1miijr62/glcRbNWRpEZh/OBU2g="
   },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "5.0.0",
-    "hash": "sha256-bpJjcJSUSZH0GeOXoZI12xUQOf2SRtxG7sZV0dWS5TI="
-  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "6.0.0",
@@ -311,8 +306,8 @@
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "10.0.301",
-    "hash": "sha256-y+d8j+OulVSjBKVKx72ojgwVvwJvFRcQ/xOu1CyBqOI="
+    "version": "10.0.401",
+    "hash": "sha256-nGvkY1TljHYGP8Bsx2s1RCti0S1DMSZZcIi9eq6cp9o="
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
@@ -361,48 +356,48 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.9",
-    "hash": "sha256-4d8r6Vyune1Qb0kwqzfGPA7BK2nvaiOenTiJedzq6sU="
+    "version": "10.0.12",
+    "hash": "sha256-0G3p03buPSiw/sZFs5aZOj63sE+8HvcJFlSgjZ4ecss="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
+    "version": "10.0.12",
+    "hash": "sha256-9zl98oXLKjTIimkpcQwLjthJEzguKucI9zQGC8CRzlE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-pliaksEAQdxyPURUVSlXpfF3LzJB93zHaeEDsaF5QJE="
+    "version": "10.0.3",
+    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.9",
-    "hash": "sha256-ouJa+84H/bfMi67v25hjEWhTIyBHaWTJAoEvArwbrGA="
+    "version": "10.0.12",
+    "hash": "sha256-/iZ7EyG34YMYPtMEIHG8r1460kSoPh0n+wVQcTZ+ukg="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.9",
-    "hash": "sha256-r120E0PUCGIh8CsZnzqDlZ7ikbT8Bg/wVYB/g+JJ7D4="
+    "version": "10.0.12",
+    "hash": "sha256-AQiYz1cpnJ47GVDbDKeYtVO7dTJzyEbQCNPgyfJfPxI="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.9",
-    "hash": "sha256-vlH4uDfclV9i7zLeeSF0a/pCiFDdg4mDyHjk0O2KM80="
+    "version": "10.0.12",
+    "hash": "sha256-RRbUwsuXO6+THgQUv52HSX1Hdb2VDq+9ULcwo8EjP58="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.9",
-    "hash": "sha256-YIqgDknwTq48X88Imdrfav3tmQ6tZwIOYsLt6dT40M8="
+    "version": "10.0.12",
+    "hash": "sha256-uXnGMBkfbEi1SMrYZtgiSg7Q5ue+CrqH9FS1dZe2N3k="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-ShB94jEtsq5X5r6xDZQ+wotZYG3OPKOCHNGy4B7NVFs="
+    "version": "10.0.12",
+    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-YzQpGAsrjLU18s016LmM7DMJKml0MzKl1bPPYJ/erEk="
+    "version": "10.0.3",
+    "hash": "sha256-ShB94jEtsq5X5r6xDZQ+wotZYG3OPKOCHNGy4B7NVFs="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -421,38 +416,38 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.9",
-    "hash": "sha256-nnhs4+Z8gNL89Dttjqt0FR6uWY5U6bQ1dIa0wwMiUno="
+    "version": "10.0.12",
+    "hash": "sha256-btuSRqd5BqC7kbtjF1xPcM33tJMo086q5ubEx7rPieo="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-JglKtC6+jfiggRUU5AXC6mR0cW1t3M33wR7WXKyJjBs="
+    "version": "10.0.12",
+    "hash": "sha256-Xs4eZg4/cHyy2L2hkDKUBkNLX6q0XV7m6o5RyTx0TsA="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-OoBCatkSA+QWbMfyFxeuEOIHb04ukPH32gNfCUsar2M="
+    "version": "10.0.3",
+    "hash": "sha256-JglKtC6+jfiggRUU5AXC6mR0cW1t3M33wR7WXKyJjBs="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-uWAZh/RdMEiwTM2311KlDKK2LBo81tIYXPTUzJXbceA="
+    "version": "10.0.12",
+    "hash": "sha256-SdrSOBqY5kT2i3ERBvBsAdtix/w7Sx55eZuncNDU2ec="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-slMiJSmykMXcy0pu/uvoCaOw7BiyBUZQWZ216ERhZok="
+    "version": "10.0.3",
+    "hash": "sha256-uWAZh/RdMEiwTM2311KlDKK2LBo81tIYXPTUzJXbceA="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.9",
-    "hash": "sha256-14V+vnaNyZeNf3pSqFQkxEpuy9WXm+Jo3llmm4UE2Y4="
+    "version": "10.0.12",
+    "hash": "sha256-Sm/99FQfb/JhL7T46yAb95W0czbMnfSI7YzzSZ5ORpQ="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.9",
-    "hash": "sha256-+8gYl7xPmeTD5UazeddRKSfMttCDCoLyhNssP0Ddk04="
+    "version": "10.0.12",
+    "hash": "sha256-hjDYh4eYvqRTCCja+jpOyGi1KABMlerzcQKyq5WVbUo="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -461,23 +456,23 @@
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.9",
-    "hash": "sha256-caid7Mp5UjoLLjpwfKuJq24mVWp+lLm7/l8DezPyNKw="
+    "version": "10.0.12",
+    "hash": "sha256-eriSK4yWlA8HC0V4J4+qQGwqceeDDR//aaXSt8VtCek="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.9",
-    "hash": "sha256-644xYxPB+PtwGUTAKJV9wByXHWFkR5Ol0p08wFQwMm4="
+    "version": "10.0.12",
+    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
+    "version": "10.0.12",
+    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-su2q/OZuG7nB3wnUTVcimy3oHSdetFh4hhmjI3f/ym8="
+    "version": "10.0.3",
+    "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -491,13 +486,13 @@
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
-    "version": "5.0.10",
-    "hash": "sha256-tAjiU3w0hdPAGUitszxZ6jtEilRn977MY7N5eZMx0x0="
+    "version": "8.0.10",
+    "hash": "sha256-uFDHjHlJ/FqSjBMlEZbSGX46M/ijrKEoKTcAEaRqaog="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.9",
-    "hash": "sha256-/fc1g1SDJI81nOZRS7W4LZIAC0ssmasqaWhgJK+9rRs="
+    "version": "10.0.12",
+    "hash": "sha256-7skJFvEdhOpB6UK1nL+C8eMnJth+mb5+4rJCTjFXD/c="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -506,8 +501,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.9",
-    "hash": "sha256-XVKJrNjPo0hojY5V4xoLxedpvkqtr4GJqkCUhLKSTcQ="
+    "version": "10.0.12",
+    "hash": "sha256-ccu5s7F57lHVQWs7hgLXEJvfxhrnQcDDkD/klZ4u1+E="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
@@ -516,8 +511,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.9",
-    "hash": "sha256-WEPtmlEexm6QSFR4ITlBHuUD5/bqMfecOxFe5hkbAPU="
+    "version": "10.0.12",
+    "hash": "sha256-l+50Kv4MsGNFWCYvklzBErWILQnbjRaVdeVZAx2mOSI="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -571,18 +566,18 @@
   },
   {
     "pname": "Microsoft.PowerPlatform.ResourceStack",
-    "version": "7.0.0.2080",
-    "hash": "sha256-dABBbYNretOIfVcvt437VZGPpBe4IYsAfkDMamJf2j0="
+    "version": "7.0.0.2129",
+    "hash": "sha256-O70Ce9aCZtWIMqpgGLTtu9gcqzvs2krlURZ9VrOgt+4="
   },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "10.0.301",
-    "hash": "sha256-NRnGQCKuJPcpwEdKsro2jyIkuMIXL3INSnIgYwlM7Yc="
+    "version": "10.0.401",
+    "hash": "sha256-pMxNSTNnCuTGDP9BW1hz9Z/9iStpGEqu7+T4SX/tpJo="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "10.0.301",
-    "hash": "sha256-41t4p268+RiaXsIDqLD4g3geOkS07UpJ37qm9jT7yp4="
+    "version": "10.0.401",
+    "hash": "sha256-uKCLYg1Nh6g4AkwCkrN8PS6dmKxvzXDsGKQN1KXp7QM="
   },
   {
     "pname": "Microsoft.Testing.Extensions.CodeCoverage",
@@ -646,13 +641,23 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Threading",
-    "version": "17.12.19",
-    "hash": "sha256-4lriaeIL8wbirIvT1sxLTsL8dny+0Puq+OFxrp/4nng="
+    "version": "18.7.23",
+    "hash": "sha256-AEtJZag+++zkx/Jt08tNCXyDtug/Mjzd8hIqys1rueU="
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Analyzers",
-    "version": "17.13.2",
-    "hash": "sha256-pfhN5HDSWbo6hmlSnCVWvnkYTqSjs8PNtSyHCEEtUjI="
+    "version": "18.7.23",
+    "hash": "sha256-KRi8KaS76bUV33CUlutuu+LDlBMH3zFEXIZBYF+OZh8="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "18.7.23",
+    "hash": "sha256-xkDoDPbBiZQIemCJ6pYuP7tt6hpS6DujYVuxDR0TE3Y="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
   },
   {
     "pname": "Microsoft.VisualStudio.Validation",
@@ -666,23 +671,23 @@
   },
   {
     "pname": "Microsoft.Win32.Registry.AccessControl",
-    "version": "8.0.0",
-    "hash": "sha256-F2/VVsc5c3RpsraXAx63P8OdZA61Hh1HbirYI3U1FT4="
+    "version": "10.0.10",
+    "hash": "sha256-wPSrqXKwXuLbJkGTpxUwGJMam569knuPq1VzMjM7+fQ="
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
-    "version": "6.0.0",
-    "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
+    "version": "10.0.10",
+    "hash": "sha256-WURA2NISoZzDBDMH7YnJcc/iI47inqJJtHMj40HhVJE="
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
-    "version": "8.0.0",
-    "hash": "sha256-UcxurEamYD+Bua0PbPNMYAZaRulMrov8CfbJGIgTaRQ="
+    "version": "6.0.0",
+    "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
   },
   {
     "pname": "Microsoft.Windows.Compatibility",
-    "version": "8.0.10",
-    "hash": "sha256-VlLNyPBhHsg96Oq3Z8/bxK0iaSQqiUsQ+hQo3rGD3FU="
+    "version": "10.0.10",
+    "hash": "sha256-V11DKZq3GaQksB3vB4fQxihz5otMAPRh4a3mOs72caM="
   },
   {
     "pname": "Moq",
@@ -716,8 +721,8 @@
   },
   {
     "pname": "Nerdbank.GitVersioning",
-    "version": "3.10.91",
-    "hash": "sha256-Oo0a9DIpm9JuvFa8RkP7HN5Txf0XV+IHf/9uP5+DJSg="
+    "version": "3.10.94",
+    "hash": "sha256-pW3ekhn5oHQ7uh9m+MTb825abo27Isvo61yO+7wUS24="
   },
   {
     "pname": "Nerdbank.Streams",
@@ -771,48 +776,103 @@
   },
   {
     "pname": "OrasProject.Oras",
-    "version": "0.7.0",
-    "hash": "sha256-xTdE5qtgID6sSvxH+xNaIbsStXTs1vPRFO6+qodXUuQ="
+    "version": "0.8.0",
+    "hash": "sha256-ecOO8ob4PUdb0yJ2Wdvccn8C5vcHWJYIidBakmgJ/pk="
   },
   {
     "pname": "RichardSzalay.MockHttp",
-    "version": "7.0.0",
-    "hash": "sha256-XytVIq4IfnFGo7LvJpgeBfk9DIT08MQ4wk+uGjIi+Zg="
+    "version": "7.1.0",
+    "hash": "sha256-K2Mdg8nHs2kKQH5YzFGtHmlXt4kMAyV97aeys/iC/bk="
+  },
+  {
+    "pname": "runtime.android-arm.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-AXodDZR+rBVRFmIIvGigQ6+Ki2AbfcQjj0AVLkzK4I0="
+  },
+  {
+    "pname": "runtime.android-arm64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-VnqXgNpSqtza0MHIKt9efH6cZbtRGn6PYcuTF2GFUtk="
+  },
+  {
+    "pname": "runtime.android-x64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-hP7DbrNZBKcipNQhXuVeNoG3epbAGNZsV1yQW2EJ6Vc="
+  },
+  {
+    "pname": "runtime.android-x86.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-B36Lm6KygalQ8piugRX+nwLADJ8DZoMuYQ4wDnVzG1s="
   },
   {
     "pname": "runtime.linux-arm.runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-m5+od7ZhlzImwSE9E7Qq1nH3A3muXwCnsvrVUoJ7+WE="
+    "version": "10.0.10",
+    "hash": "sha256-Vu3PkNbKZxqHNmrC5Gt0T1fEed+lbZNj8uwtFNwItaE="
   },
   {
     "pname": "runtime.linux-arm64.runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-IgbG3HT3A0VItWl5asE7Hk0zaQjQneKQS9f65cQAjLI="
+    "version": "10.0.10",
+    "hash": "sha256-Vxyb2RJB3Zqkcx9KsA28GTrAJO39eSvD88oXSQhMSCI="
+  },
+  {
+    "pname": "runtime.linux-bionic-arm64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-XE04O148VCBgoprnks7OR/Fp508IuYWE4yGSedIeMoY="
+  },
+  {
+    "pname": "runtime.linux-bionic-x64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-B7loyWZNCMi2xTC6ec3msG1uYkeLZAnwrtHDMH//9j4="
+  },
+  {
+    "pname": "runtime.linux-musl-arm.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-LnT0+aanmVVfCl+iCJbcxWUy+PaEV5p/YcC/roEwAlM="
+  },
+  {
+    "pname": "runtime.linux-musl-arm64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-1ozZ9CfSGgdz1u59cjW7PMlU7sv3Tlf3HelyMnQUr/Q="
+  },
+  {
+    "pname": "runtime.linux-musl-x64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-eEn2G5tgtQEU8mNpGvRrcBV+sAEt7HOHaLOui2nbXNI="
   },
   {
     "pname": "runtime.linux-x64.runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-44oujSHhc0Nl2WCvLYkScrAyqNAlbGfOnlzPwCofwlA="
+    "version": "10.0.10",
+    "hash": "sha256-I4afg5tBQcUB8nUbZt8gGbgMt0DdyE61lQNtQ6KxmbA="
+  },
+  {
+    "pname": "runtime.maccatalyst-arm64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-sh+nWWu3NLZvKPfqDuZ51Id/40TLNA423D++4fRaLKg="
+  },
+  {
+    "pname": "runtime.maccatalyst-x64.runtime.native.System.IO.Ports",
+    "version": "10.0.10",
+    "hash": "sha256-8SV/3Elj4CMObroh+vjW9euwpgzhF+6cEe3bPbidkTg="
   },
   {
     "pname": "runtime.native.System.Data.SqlClient.sni",
-    "version": "4.7.0",
-    "hash": "sha256-cj0+BpmoibwOWj2wNXwONJeTGosmFwhD349zPjNaBK0="
+    "version": "4.4.0",
+    "hash": "sha256-fqYLXAyMXfKXKx1A+E62vt2fiJOyfR+m3wMbULy/lpc="
   },
   {
     "pname": "runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-BqExVU/zHj7o++mzOpY9y+i9yZZVbcGmO/D4mRzigY8="
+    "version": "10.0.10",
+    "hash": "sha256-Dskf0HqSqw9g89xVonGNERmdlAYSybWBt68wNJfXhI4="
   },
   {
     "pname": "runtime.osx-arm64.runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-oFMF60yyTy3fXwLlXJkNUtzdRz4EyxevAUIcfcVESCE="
+    "version": "10.0.10",
+    "hash": "sha256-PElWsox0ci6QV7nn5e+LTylOXlET+eHOmsNrqOOUMEg="
   },
   {
     "pname": "runtime.osx-x64.runtime.native.System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-b2J9DcunMtChpuyNC0XN39Z01Wr738HI/syJW1n9bfE="
+    "version": "10.0.10",
+    "hash": "sha256-kWw7CtgtgkOAh5Umf4791qzShnBZHBou3jXA95FEOjM="
   },
   {
     "pname": "runtime.win-arm64.runtime.native.System.Data.SqlClient.sni",
@@ -831,13 +891,13 @@
   },
   {
     "pname": "Sarif.Sdk",
-    "version": "5.4.3",
-    "hash": "sha256-2BzddiajgrBD7fgGd2Y5G/IkWyvMGSGx5hdj0k4pLW4="
+    "version": "5.7.0",
+    "hash": "sha256-rUEuS5XSGvGFd3UHsVGSf0OYBvky9EdwKUdwVPp9CRU="
   },
   {
     "pname": "Scriban",
-    "version": "7.2.6",
-    "hash": "sha256-HpDJGu+9Wj5f3IrF6GL5Xk5HDKAh+NphwmkkAGwDrF8="
+    "version": "7.4.0",
+    "hash": "sha256-sTsdKz9eMuTUoOYLj7e3mGCB41dibkh1l0yowb9vt+4="
   },
   {
     "pname": "Semver",
@@ -846,23 +906,23 @@
   },
   {
     "pname": "SharpYaml",
-    "version": "3.12.0",
-    "hash": "sha256-oF9m2LPMgzloUuDH9bBD4VzT5yoETvq9t5xz0Y3WlLQ="
+    "version": "3.13.1",
+    "hash": "sha256-956AM3HrVl1nxH0n9/zqEoEkJLsIJsrpXKPr6tqiZMI="
   },
   {
     "pname": "Spectre.Console",
-    "version": "0.57.0",
-    "hash": "sha256-U9laoSO2qC3SDBc4ZAMN0st4WOWqSy7lV/Dq0DsW02c="
+    "version": "0.57.2",
+    "hash": "sha256-ORLa6NVkaski0XYP4Mg+BtxO7kuIZNOOGFG1uJHrwww="
   },
   {
     "pname": "Spectre.Console.Ansi",
-    "version": "0.57.0",
-    "hash": "sha256-3qRoj08CoKPCCqJW2NN8BFb/hhnV6oHz6okfcn9tY20="
+    "version": "0.57.2",
+    "hash": "sha256-pL8hSDbW0Cy9jpr9HKsfUPzY1WvWP7l0VndwpxHWjCw="
   },
   {
     "pname": "Spectre.Console.Testing",
-    "version": "0.57.0",
-    "hash": "sha256-YBx2miX5NmWRSvwbzzTpOs8DQWVBikkFaayBcq13nZ8="
+    "version": "0.57.2",
+    "hash": "sha256-23qTDqP5h6MpXzIUwbpNcMvBKjfCGJO2wty0uXuVuuU="
   },
   {
     "pname": "Sprache.StrongNamed",
@@ -896,123 +956,113 @@
   },
   {
     "pname": "System.CodeDom",
-    "version": "8.0.0",
-    "hash": "sha256-uwVhi3xcvX7eiOGQi7dRETk3Qx1EfHsUfchZsEto338="
+    "version": "10.0.10",
+    "hash": "sha256-xmuoa7ejwrNsha6hXLm0zsagGrUsoCe8Dd+5xFiNWvI="
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.11",
-    "hash": "sha256-SJ8q/PVeR3pwEb5/Xh7hgq6VWzA/OWx27ULt5qwaOEw="
+    "version": "2.0.12",
+    "hash": "sha256-SUCaKOYrCvfw3JjQcJhyXryXaa8ao7BmctGfYoR7zuk="
   },
   {
     "pname": "System.ComponentModel.Composition",
-    "version": "8.0.0",
-    "hash": "sha256-MnKdjE/qIvAmEeRc3gOn5uJhT0TI3UnUJPjj3TLHFQo="
+    "version": "10.0.10",
+    "hash": "sha256-EBmfqd9YK1zk8TsudUUROvIjI+YfgBVktUgUC70omsE="
   },
   {
     "pname": "System.ComponentModel.Composition.Registration",
-    "version": "8.0.0",
-    "hash": "sha256-m0DmAA1V3/sbvy0YFrQeODAXGGPMmBExHYlAyZlE6j8="
+    "version": "10.0.10",
+    "hash": "sha256-P+mMF+nXCg2FdGU9wMsVPvR9UsTMee06t0+Mg+C4HLw="
   },
   {
     "pname": "System.Configuration.ConfigurationManager",
-    "version": "6.0.0",
-    "hash": "sha256-fPV668Cfi+8pNWrvGAarF4fewdPVEDwlJWvJk0y+Cms="
+    "version": "10.0.10",
+    "hash": "sha256-NsxFkMIcwwlosEizeswM8CkiS5Eso3gU3IorLW0fNlg="
   },
   {
     "pname": "System.Configuration.ConfigurationManager",
-    "version": "8.0.1",
-    "hash": "sha256-2vgU/BBFDOO2506UX6mtuBQ9c2bCShLLhoy67l7418E="
+    "version": "6.0.0",
+    "hash": "sha256-fPV668Cfi+8pNWrvGAarF4fewdPVEDwlJWvJk0y+Cms="
   },
   {
     "pname": "System.Data.Odbc",
-    "version": "8.0.1",
-    "hash": "sha256-LmqokSy9D1SDDFiezsOKyhT47vHwAbRqVX68Alp/uwk="
+    "version": "10.0.10",
+    "hash": "sha256-TXbu8VFhxprYuUwABBUKxfbaRC9aNuFP03IWtfU/4qc="
   },
   {
     "pname": "System.Data.OleDb",
-    "version": "8.0.1",
-    "hash": "sha256-umcrU6CFFItewo5y2JYsBFM5lu45r0f9Jkh/3g9xtto="
+    "version": "10.0.10",
+    "hash": "sha256-RvG9WanAcrA0KwUCIx/yijRn7/HoPdDALabwuHHpCP8="
   },
   {
     "pname": "System.Data.SqlClient",
-    "version": "4.8.6",
-    "hash": "sha256-Qc/yco3e0+6jP8UiMA0ERlfSEKdINv0BmHixh9Z8fJQ="
+    "version": "4.9.1",
+    "hash": "sha256-jsjLF1pojTAIlyOfinZLWcwOxUKjV5LUHGjAtOYt7aM="
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "6.0.0",
-    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
+    "version": "10.0.10",
+    "hash": "sha256-W9svfJjduqOvqDmAYxu051l61Kr2SZHYmDXhSBIdSmE="
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "8.0.1",
-    "hash": "sha256-zvqd72pwgcGoa1nH3ZT1C0mP9k53vFLJ69r5MCQ1saA="
+    "version": "6.0.0",
+    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
   },
   {
     "pname": "System.Diagnostics.PerformanceCounter",
-    "version": "8.0.1",
-    "hash": "sha256-B+rMR/+8rOA9/5PV77d8LUQyZdlL04+H2zLJMBHic4Q="
+    "version": "10.0.10",
+    "hash": "sha256-VQlKu3w1gm+MP8RLYRXXrpQpSG8lMrEO2cR/O+IhHXA="
   },
   {
     "pname": "System.DirectoryServices",
-    "version": "8.0.0",
-    "hash": "sha256-a6ECGvsDqHPZuaG920zMjcCOBD2Kvg8jWpSacgL4a7A="
+    "version": "10.0.10",
+    "hash": "sha256-cF9FsNBeJeqPaBVCssRal9I8vzH3//AtvHJ+KFOYS7Q="
   },
   {
     "pname": "System.DirectoryServices.AccountManagement",
-    "version": "8.0.1",
-    "hash": "sha256-dtsdt9e1VJZbTshj7AC2k3gQ+0qGmv5haRhHkCjHm6M="
+    "version": "10.0.10",
+    "hash": "sha256-i/+dr3hWksNTM3tTie/WMRjMH7mLbAjXPWpDXFEc170="
   },
   {
     "pname": "System.DirectoryServices.Protocols",
-    "version": "8.0.0",
-    "hash": "sha256-Hq3/Y2QpZlJUY52W6WYpiUSQsiMWlxvevLBF+icpGzo="
+    "version": "10.0.10",
+    "hash": "sha256-Q7/sv95LHECJM/Qtl5GFru20B4eOv+eJbi4UyuOOOiE="
   },
   {
     "pname": "System.Drawing.Common",
-    "version": "6.0.0",
-    "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
+    "version": "10.0.10",
+    "hash": "sha256-kHJHgIhFa9+HN86in89Y2NDxy5Cz/r2sSOguFQhXKt0="
   },
   {
     "pname": "System.Drawing.Common",
-    "version": "8.0.10",
-    "hash": "sha256-GOmBRym8DI9J3t2apGV0fTdpTgFL3hCJtzeUvgDDGD4="
+    "version": "6.0.0",
+    "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.10",
-    "hash": "sha256-TPzhNJAi0x/X5NoYu62MbRLB7GgVCneSqRDbV3aYQ0M="
+    "version": "10.0.12",
+    "hash": "sha256-2RjeBEFopI4UinPoTG22+P6lcJY4SNxMA2MarZeVjdE="
   },
   {
     "pname": "System.IO.Packaging",
-    "version": "8.0.1",
-    "hash": "sha256-xf0BAfqQvITompBsvfpxiLts/6sRQEzdjNA3f/q/vY4="
-  },
-  {
-    "pname": "System.IO.Packaging",
-    "version": "9.0.5",
-    "hash": "sha256-8DuHUH6bU/FPnwW1rBxlvy8/jjMaZjgNvuWJCapINtU="
+    "version": "10.0.10",
+    "hash": "sha256-/+lHl0lzd0hpK3HpzsLehrskcBjdVjbG8qkL4aFuRk4="
   },
   {
     "pname": "System.IO.Ports",
-    "version": "8.0.0",
-    "hash": "sha256-G8j9c0erBzZfJAVlW08XoE58gPhiNWJE78sFaBV2e4Q="
+    "version": "10.0.10",
+    "hash": "sha256-zg9wEiNWo/HNINrCjDl+XuxXs+g2dQ+U8SwVG05aw5w="
   },
   {
     "pname": "System.Management",
-    "version": "8.0.0",
-    "hash": "sha256-HwpfDb++q7/vxR6q57mGFgl5U0vxy+oRJ6orFKORfP0="
+    "version": "10.0.10",
+    "hash": "sha256-FAyMQ6ouxpt5/tdVv62lNp/3hiUbV8uAI4YoKMmj2oE="
   },
   {
     "pname": "System.Memory.Data",
-    "version": "10.0.9",
-    "hash": "sha256-YG/jwFNDCP9VD35Ap18tQGyQmPlbSdA7Ut3gilMSglc="
-  },
-  {
-    "pname": "System.Private.ServiceModel",
-    "version": "4.10.0",
-    "hash": "sha256-SIUm4sBAdr1cVtGIXC6sHI6nBi0NWQ6Tuo4TSXaFiAA="
+    "version": "10.0.12",
+    "hash": "sha256-pFKITnfHyrZiayzmvUmCzWXTLdFgUWNisKAaeCePj0A="
   },
   {
     "pname": "System.Reactive",
@@ -1021,13 +1071,13 @@
   },
   {
     "pname": "System.Reflection.Context",
-    "version": "8.0.0",
-    "hash": "sha256-4ArfguTY4FmbNccexnqwMpmTkDHlA5sCczQ5Ri5kA94="
+    "version": "10.0.10",
+    "hash": "sha256-eO8XZDqhCYOZLJvImPkkFp+XBMZgyiW+aySVmUE/sS8="
   },
   {
     "pname": "System.Runtime.Caching",
-    "version": "8.0.1",
-    "hash": "sha256-Uj9k5meIDXlEm8V5MWyzaWz4YA+8OWHE5K8kMq0kTR4="
+    "version": "10.0.10",
+    "hash": "sha256-NgeEHJlky770z3ooS5BuZ9C+zWweKHwYpQM0aK1SBC8="
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
@@ -1035,9 +1085,9 @@
     "hash": "sha256-wkOQUOTzvVWfKXgXn70uCBXGc6Tug9ocuqC62Nz/a28="
   },
   {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "8.0.1",
-    "hash": "sha256-KMNIkJ3yQ/5O6WIhPjyAIarsvIMhkp26A6aby5KkneU="
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "10.0.10",
+    "hash": "sha256-sKm55fvpXHZIH5Jw+zTz06BwMb8Nog5+1LgxPyU5lbk="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -1049,11 +1099,6 @@
     "version": "6.0.0",
     "hash": "sha256-Wi9I9NbZlpQDXgS7Kl06RIFxY/9674S7hKiYw5EabRY="
   },
-  {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "8.0.0",
-    "hash": "sha256-fb0pa9sQxN+mr0vnXg1Igbx49CaOqS+GDkTfWNboUvs="
-  },
   {
     "pname": "System.Security.Cryptography.Xml",
     "version": "10.0.10",
@@ -1061,68 +1106,63 @@
   },
   {
     "pname": "System.Security.Permissions",
-    "version": "6.0.0",
-    "hash": "sha256-/MMvtFWGN/vOQfjXdOhet1gsnMgh6lh5DCHimVsnVEs="
+    "version": "10.0.10",
+    "hash": "sha256-vY1j0WXgY0XqdXlaK2QGEoi4vuIKoO7UUGd/9ZDyBtw="
   },
   {
     "pname": "System.Security.Permissions",
-    "version": "8.0.0",
-    "hash": "sha256-+YUPY+3HnTmfPLZzr+5qEk0RqalCbFZBgLXee1yCH1M="
+    "version": "6.0.0",
+    "hash": "sha256-/MMvtFWGN/vOQfjXdOhet1gsnMgh6lh5DCHimVsnVEs="
   },
   {
-    "pname": "System.ServiceModel.Duplex",
-    "version": "4.10.0",
-    "hash": "sha256-vDnBmdc/douzYpyRYihpoRNepi0tDWDLyNfhYjslewY="
+    "pname": "System.ServiceModel.Http",
+    "version": "8.1.2",
+    "hash": "sha256-GxsvgZ0yPRnmDNefzGJ+kbkMdXhEQgfHW6HIm6a53nY="
   },
   {
-    "pname": "System.ServiceModel.Http",
-    "version": "4.10.0",
-    "hash": "sha256-LX217zvhSEgj2lXPUZjuY55e16/2BfiDyHf5IvP7zaw="
+    "pname": "System.ServiceModel.NetFramingBase",
+    "version": "8.1.2",
+    "hash": "sha256-FN6BaQx5mazdKIZUfISSmBg9CJq+cWY7ouRi2dGT/rk="
   },
   {
     "pname": "System.ServiceModel.NetTcp",
-    "version": "4.10.0",
-    "hash": "sha256-lFhHA3n2Antyx/CfhDaxLP9ViHofAnN4asKA/hIAO2s="
+    "version": "8.1.2",
+    "hash": "sha256-hv2Pnmu0ye7QGNMO7KRXuA1FwAcyzpENypV2l+cWcLE="
   },
   {
     "pname": "System.ServiceModel.Primitives",
-    "version": "4.10.0",
-    "hash": "sha256-3AzRMkvZ/44Gfcsx/RKH7k4Yb74WFJSPr9CelyIFK6g="
-  },
-  {
-    "pname": "System.ServiceModel.Security",
-    "version": "4.10.0",
-    "hash": "sha256-XB+Zpv2+ahf1mRomy/6eLiZ/vLpT4HhFPUMPfU/2H9Y="
+    "version": "8.1.2",
+    "hash": "sha256-Jk3VmzD96gZElEjJZapM/ovJB8lK9hi+uglXwg/5U6Q="
   },
   {
     "pname": "System.ServiceModel.Syndication",
-    "version": "8.0.0",
-    "hash": "sha256-vKgiDGQBcaEQiWpfU6kGRtlJslBQXtFGqF+EVk/u7kI="
+    "version": "10.0.10",
+    "hash": "sha256-Bz7iOD1rBUzOILo18U0MMweU9SK3+OC0cti067YlLVI="
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "8.0.1",
-    "hash": "sha256-2cXTzNOyXqJinFPzdVJ9Gu6qrFtycfivu7RHDzBJic8="
+    "version": "10.0.10",
+    "hash": "sha256-B9P6/QOgyiKal0XzLRzksvenZ91mEd1w07NM9Io54rI="
   },
   {
     "pname": "System.Speech",
-    "version": "8.0.0",
-    "hash": "sha256-ogtnRBUcTruWZ0NVivKUupkVPAINigOBuJ0Gv/T1wQk="
+    "version": "10.0.10",
+    "hash": "sha256-5L+YiSmTyndOFMh+7+EQYEgPCXF09+YTh6XL7OPiFHQ="
   },
   {
     "pname": "System.Web.Services.Description",
-    "version": "4.10.0",
-    "hash": "sha256-zpx/LCb2ofqdR0Z8KOqYI2xkuacv2wASKPZ06gesgog="
+    "version": "8.1.2",
+    "hash": "sha256-ki35jzv3V1cjAgKZVX+vxz0qPnpoGNmef8wQXKs3tUg="
   },
   {
     "pname": "System.Windows.Extensions",
-    "version": "6.0.0",
-    "hash": "sha256-N+qg1E6FDJ9A9L50wmVt3xPQV8ZxlG1xeXgFuxO+yfM="
+    "version": "10.0.10",
+    "hash": "sha256-jAbvbOUPHvVDZuWKoIr2AtKNWFTnopK/QEK2rmnL4lo="
   },
   {
     "pname": "System.Windows.Extensions",
-    "version": "8.0.0",
-    "hash": "sha256-aHkz7LtmUDDRS7swQM0i6dDVUytRCMYeA2CfaeVA2Y0="
+    "version": "6.0.0",
+    "hash": "sha256-N+qg1E6FDJ9A9L50wmVt3xPQV8ZxlG1xeXgFuxO+yfM="
   },
   {
     "pname": "TestableIO.System.IO.Abstractions.TestingHelpers",
@@ -1131,12 +1171,17 @@
   },
   {
     "pname": "TestableIO.System.IO.Abstractions.Wrappers",
-    "version": "22.1.1",
-    "hash": "sha256-1dLAGZ6XaKlxWsYljNgEsQXG8ET4mubrYxLBNpdee6I="
+    "version": "22.2.0",
+    "hash": "sha256-YUzACGTLDZ8R5S8JoXFYXRtmytFxXE2jFuDHJw5feXw="
   },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
     "version": "10.1.0",
     "hash": "sha256-zS5HAJ+iZbjsiiqPE0+M+0PMGxOH1Bsmm3vdNSKoYPU="
+  },
+  {
+    "pname": "Testably.Abstractions.FileSystem.Interface",
+    "version": "10.3.0",
+    "hash": "sha256-uSzMsiXAKZK6NbwXa59zIbCkfI9qwuWsrm5yoLrheKU="
   }
 ]
diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 1fe9768a4296..eb55a836b7b0 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "bicep";
-  version = "0.47.16";
+  version = "0.48.1";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "bicep";
     rev = "v${version}";
-    hash = "sha256-V8YpTc7GqP42a+Z/cKW/R4WrwbCyPY0+kYuotA4ec4E=";
+    hash = "sha256-xSku1qRjeKIDtbLTVAePtKb3N9sAxt+uZ2aSqNfvGiw=";
   };
 
   postPatch = ''
