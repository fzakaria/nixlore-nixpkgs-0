From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.11.6 -> 26.14.0
Date: Fri, 27 Nov 2026 18:26:04 +0000
Message-ID: <594296.patch.09557243c715@nixpkgs.nixlore.dev>
In-Reply-To: <594296@nixpkgs.nixlore.dev>
References: <594296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594296/commits/09557243c71562835a437a9da31cf839284f9970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 332 +++++++++++------------
 pkgs/by-name/er/ersatztv/package.nix     |   4 +-
 2 files changed, 163 insertions(+), 173 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 240de0f2e3d9..320f88995826 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Acornima",
-    "version": "1.7.0",
-    "hash": "sha256-RMdNhr9GinGYY4C3h78y/Go47NwpM5b9EFawu5Tb9AQ="
+    "version": "1.9.1",
+    "hash": "sha256-FzDP2A8s8ICuCOZgz0FsNEI3AxpA0QhPiuz1yJo4lVs="
   },
   {
     "pname": "AdvancedStringBuilder",
@@ -11,18 +11,13 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.5.0",
-    "hash": "sha256-290+oGXJRDf3q06rRrcQmg3XbKYhgIa6xjn5vUJWRJ4="
-  },
-  {
-    "pname": "AngleSharp",
-    "version": "1.7.2",
-    "hash": "sha256-1X13CsRhBZUnovpom/1x2uNYJwoNLQO7gLs/L3x1szw="
+    "version": "1.10.0",
+    "hash": "sha256-9A+nRHLy9SXgMJGCRovOnR9xD97FcRnyw/x5QSznD90="
   },
   {
     "pname": "AngleSharp.Css",
-    "version": "1.0.2",
-    "hash": "sha256-vfAKu0IE5hx5QJXMSB3lK2ds6poeDsse4rOOS2yAXmI="
+    "version": "1.4.0",
+    "hash": "sha256-WXSmyv9S6PeSWCv7ZtjHVL51T13ScoOUde9l1RkuGvQ="
   },
   {
     "pname": "Blazored.FluentValidation",
@@ -61,8 +56,8 @@
   },
   {
     "pname": "Dapper",
-    "version": "2.1.89",
-    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "Destructurama.Attributed",
@@ -161,8 +156,8 @@
   },
   {
     "pname": "HtmlSanitizer",
-    "version": "9.2.1039",
-    "hash": "sha256-QetNfjswzKEpL5gFco7k1C6eVztyhnahkn8IM8cmzrw="
+    "version": "11.0.26",
+    "hash": "sha256-akPuA40pVHFeAFGUfsi36FZ6zhl8npvc3mxsycU1sUI="
   },
   {
     "pname": "Humanizer.Core",
@@ -181,23 +176,23 @@
   },
   {
     "pname": "Jint",
-    "version": "4.17.0",
-    "hash": "sha256-MzDTp8f5ZAYB4NuJ9+CebzXYN7HInAbEz2/R3FYsvlk="
+    "version": "4.18.0",
+    "hash": "sha256-lzxukodT/wGlW0K950epNGErDALwn6P4uc9jkLS1luI="
   },
   {
     "pname": "Json.More.Net",
-    "version": "3.0.1",
-    "hash": "sha256-U4Ers0TkbNsrC8TBJsuQcm9IHirf2BRCOf+9uaOhQSs="
+    "version": "3.1.0",
+    "hash": "sha256-W6X3+bWPk2YOwEMsQo17Hs8/WEiUaaOXveecHG4dX4I="
   },
   {
     "pname": "JsonPointer.Net",
-    "version": "7.0.3",
-    "hash": "sha256-K/R8lruhgsehLcxNQhRkoAOMY4Xr5XIb4q41O8hlhIg="
+    "version": "7.1.0",
+    "hash": "sha256-IKD97jNB4X+UabHaVPnoX6Nj+in8j4ML9MTucSkxyVA="
   },
   {
     "pname": "JsonSchema.Net",
-    "version": "9.5.0",
-    "hash": "sha256-gtK6WXnyoFYCkhHZwuOLw0/GP2uWh3gUErBQRUQ9t2I="
+    "version": "9.7.0",
+    "hash": "sha256-CSNr8sLXhhcuFD96izDpIQbUABknXWynEdk6cmhIY+M="
   },
   {
     "pname": "LanguageExt.Core",
@@ -246,8 +241,8 @@
   },
   {
     "pname": "Markdig",
-    "version": "1.5.1",
-    "hash": "sha256-9okSOVsDrku03tr8xwaX4eXKZshIC27gjIFX818h/sQ="
+    "version": "1.6.0",
+    "hash": "sha256-WkFmiIGyhqpTGtN7XJ1MiL9o2l3xzsnxKPT84I5RC7I="
   },
   {
     "pname": "MedallionTopologicalSort",
@@ -279,35 +274,30 @@
     "version": "5.0.0",
     "hash": "sha256-THQ8Z7DAoMDEqAS7feAmAt82NvU7H90Y+jYwC7NwL+0="
   },
-  {
-    "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.14",
-    "hash": "sha256-IHNVWOWe+8EBvSMJ577+mGr6CIylfKyy/6h4X04dbpQ="
-  },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.14",
-    "hash": "sha256-u0YqYdJvA8DhfBsUKYFaeuqWcw9neG+8LCebQ8UEK/Y="
+    "version": "10.0.15",
+    "hash": "sha256-+5SqGVwHl9fznbtL4axw17YskkEbEueSRtgzLepnD14="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.14",
-    "hash": "sha256-zLk3g2vrYm9xgbV7R0uUOJsnZJ5Y9EMtlOOWek0rPLM="
+    "version": "10.0.15",
+    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.14",
-    "hash": "sha256-9hnstCqkUQiUnbxPlPfZoZ8Re4bOtvfVYDPkbnJnYZ4="
+    "version": "10.0.15",
+    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.14",
-    "hash": "sha256-apfyJFWq5DvIZkcs8dTP3LxNZSCRwYfwKgIpbeM69g8="
+    "version": "10.0.15",
+    "hash": "sha256-AhwLxQ8+h3z4/9XTu6BmaVBYRAb2kZDYc15DFpwh/Ok="
   },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
-    "version": "10.0.14",
-    "hash": "sha256-c5kWXHsh9tCE3kaBSbm3q7S+NfV/OLCMBkloL2eyFbY="
+    "version": "10.0.15",
+    "hash": "sha256-S3ua2DKfdlXg2DFO92rOVWXde5je05Bhv6bS7r31308="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -366,8 +356,8 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "9.0.15",
-    "hash": "sha256-4KjfN468fFj8sapfSv4FzYpuhTie89UJ5jg18Nm06zc="
+    "version": "9.0.23",
+    "hash": "sha256-DAeiXR3ScR2JJY38Q0JMIMhfa3SCdEA00UyhlPXy9Ak="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
@@ -376,23 +366,23 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "9.0.15",
-    "hash": "sha256-Ou8paIss4D6SL2T4mUB3URVD9gkpK6YQ+mmvTuwmxzg="
+    "version": "9.0.23",
+    "hash": "sha256-MC7clsK7wQ2gIu4HgESRgy2/HFaEm2wSIU/uYSOQPY4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "9.0.15",
-    "hash": "sha256-JISfrDTChiNqsXiwIh9hMOjLTUJcdkakFPjUqC3IXb4="
+    "version": "9.0.23",
+    "hash": "sha256-haxLf2VYiA9axDcZMpWyOgGNLep+sVQCLMa+CxUM41E="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "9.0.15",
-    "hash": "sha256-8/WBMCzYsfpJXLzH70Z1Yz4RUjHWf6vWBBMVb3VwEjM="
+    "version": "9.0.23",
+    "hash": "sha256-UKrEg7NaqR6jCuVK/2gnhvagrpUwsnXqB8TguyHQk/s="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "9.0.15",
-    "hash": "sha256-4SPaldOH+RASmKSfLGViFf9gzZ3OsAvpBrm5TReqcn4="
+    "version": "9.0.23",
+    "hash": "sha256-oDmn2laKQODfZBe2RObZzzNfTi9ABkTllOF6JyAZQBo="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
@@ -401,8 +391,8 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "9.0.15",
-    "hash": "sha256-Z/HgAgCHY2nWaOOWh5AYDTn1CpEZyNQJDOFv1GNlvp4="
+    "version": "9.0.23",
+    "hash": "sha256-6LJQI5+1Gt3l5b6TbtTMnIWts/jUjFzjtGUDKbRorIg="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
@@ -411,13 +401,13 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "9.0.15",
-    "hash": "sha256-Ydym7NoDB8wADqoG5k5fTT81Dlcqe5yyfSCfknQxz1M="
+    "version": "9.0.23",
+    "hash": "sha256-ERi+ruE0NlrADDLXGq12+nP+z/gLEkGd+kpnpkupO40="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "9.0.15",
-    "hash": "sha256-j8y6Iy2M+56wWXdLBo6ZDWk6UlA128kdrsAh9VBDnRg="
+    "version": "9.0.23",
+    "hash": "sha256-DOCUD6Uc3fctOjduYLRm1So6Jizc42b82GQ6oN/dlLA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
@@ -426,28 +416,28 @@
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.14",
-    "hash": "sha256-sRRF03887lSMO7RZ9W3lB9ZIY6PEWoLwgfxutcfoJE8="
+    "version": "10.0.15",
+    "hash": "sha256-CGCPBE9J7vMPr8ZLJYi62/klLPEbCVGuIoB5jBvmrLA="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-K+XFw6cOVFHCsHc4r9/c6gKWgu90Zq+EHeZkFVOABEs="
+    "version": "10.0.15",
+    "hash": "sha256-qENGEykyG7eP45gv2AI2heR+B7oj84uvdnOCPkvmmxY="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "9.0.15",
-    "hash": "sha256-x10lmXDYMA3mUS71ujHYKvDJSToDGVp5ajvxV0QaHuE="
+    "version": "9.0.23",
+    "hash": "sha256-9t6qeEIlFOCtDmwQcdbubQf+f/dEXZ3+4HAjC6Dw5/8="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.14",
-    "hash": "sha256-MWPEjHpOVA+P4EiLnOBKaflAx9UY90XGVTMQozlO3m8="
+    "version": "10.0.15",
+    "hash": "sha256-sD7sGBbMZN5g/1CLb6fDG7XZ2eA53JK9sO2ldtAjMd0="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "9.0.15",
-    "hash": "sha256-nlXdfEfziMtU3cEyadBlwU2ev3d+KtKSt9Sskgejteg="
+    "version": "9.0.23",
+    "hash": "sha256-Jt7wwhgh24rtba+ioBQxf2GB4VN8NFCWnTx4wFuXaB0="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
@@ -456,8 +446,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.14",
-    "hash": "sha256-sMoVuQeKRc/12LSIz9HHVzXMQCDRPDDbeXM+QkJu9a0="
+    "version": "10.0.15",
+    "hash": "sha256-M2WUAYW8Zesq1CZvBGoeBZKQ9XtFB/oLVEQqzCa0kTY="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -466,8 +456,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-lsCkICXAFxXnAqGv4i0L0UMEqO8vjmXIy6ZuhellwO0="
+    "version": "10.0.15",
+    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -476,8 +466,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.15",
-    "hash": "sha256-oiFKtv9fTTQrlk4C/fMY0Jp0ZcxlbvN2WEsMVfPw9J8="
+    "version": "9.0.23",
+    "hash": "sha256-dxhhG9nEgiMi7HHWd1GDLRinL2YAyRODAKkHkARYyXw="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -491,8 +481,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.14",
-    "hash": "sha256-1uCl0r+ku7c/ZPcx7sl44kP4CSc6D9TxUNzu07e0Ma8="
+    "version": "10.0.15",
+    "hash": "sha256-9AAXY881gvlRNGFBiddppVceQekY03k3hzZEgs/hXV4="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -501,18 +491,18 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.14",
-    "hash": "sha256-EU4Bk0tjcAnVW009aOsGoi6xtv/75w2wlEJ2OP53LUk="
+    "version": "10.0.15",
+    "hash": "sha256-2rEiL9H3hUhp7QxzAvhUVsMzNwEVIjq4IksvXSv7Yhg="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "9.0.15",
-    "hash": "sha256-9GklcF6RO6QPZTSLzCe/Vy7mPLJIq4lbHhQ9xg+Nvlo="
+    "version": "9.0.23",
+    "hash": "sha256-NzNb0ojfTaExok5jIW+iT4PjuugYU9OoNCYD8/QTLak="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-eaweSAmGYrBSKR5eCCnTf476Zae1RCfsEFQWmVlcrd8="
+    "version": "10.0.15",
+    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -526,8 +516,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.15",
-    "hash": "sha256-hszOr6dqOMuiuWPlIbBvqtay42oZfeWtwqX92rvM2MI="
+    "version": "9.0.23",
+    "hash": "sha256-2vDKHRwGwdbPiMWRqg1/aWJmmXhnX68F5VJCAW/Ya3k="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -536,8 +526,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.15",
-    "hash": "sha256-g8Fe7eV3NX5av6rRA9nlvuf8Pc+0ht7eiVQ8YLG+T2o="
+    "version": "9.0.23",
+    "hash": "sha256-fU+pA65sRbU+507kHpZU3c6VhhwNpmn6R0uth0BqQQA="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -546,8 +536,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.14",
-    "hash": "sha256-t115clhvOtgKyGVZANfdCMA9zjSIPd4nPi6fVyMzLWk="
+    "version": "10.0.15",
+    "hash": "sha256-TOTvZ8AxwC9JISgDqnDnl4dBZ7hiCSUR7pEAVFd5mxE="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -556,8 +546,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-80XD5+WLXDLP52OHyB/avAdKJDjQdo0rdh0+IgNsntk="
+    "version": "10.0.15",
+    "hash": "sha256-vzVIGRfekcbSGX1+m+SlMb7QjjvcWiwYA9EDD5tetg4="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -566,8 +556,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-w8oXMVNZjf6c5z7emAR5GNXtmhGK9Wrr/xjuxSpgbVs="
+    "version": "10.0.15",
+    "hash": "sha256-Vpe5Zqt2d1/+ipiIXxs43rTUYBpn3kItN4hatEG5jBo="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -576,13 +566,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-tm5E2Ts5DkAgPwtVYJsuNNGCR8a36bIEL9rmoDLmxZg="
+    "version": "10.0.15",
+    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.14",
-    "hash": "sha256-WvZVV0xn/8TwfqlFO2NfxdOWyJEyCoUZOKwiKLWpAt0="
+    "version": "10.0.15",
+    "hash": "sha256-i3jog8PfrNM1CgSPh8GSSFv/LqZSgQX/VlB3PrMmqrY="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -591,13 +581,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.14",
-    "hash": "sha256-/cSTTzhXSCwqHP/UnB0L9ALxCxGwCTOm/GIugbUlJHQ="
+    "version": "10.0.15",
+    "hash": "sha256-NSSLSqMBermOw7x+9jq0Apx+ogj9WDPcfW7AG3jwfwQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "9.0.15",
-    "hash": "sha256-V4ylLCMDJnQzmbR+20+NUlXXw6a3SpGn5VIZ1eCrjuU="
+    "version": "9.0.23",
+    "hash": "sha256-P4j2H8qkCLWPERqRew7uL+N0aKPNNqKnRugLCGsS2gI="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -611,13 +601,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
+    "version": "10.0.14",
+    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
+    "version": "10.0.15",
+    "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -631,8 +621,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.15",
-    "hash": "sha256-n8lNcXF+LGLOfYGn6eQ8iFO6eV+XyP2PjVknG73sQbM="
+    "version": "9.0.23",
+    "hash": "sha256-TEp4kzviAojmeonfJczwzNbvQqjZ12pWhGzwv0fQTG0="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -641,18 +631,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.14",
-    "hash": "sha256-KpSvWLe9KPlz2mOI4KQoHWjUbvwZLy7ptm4pV2GY6Cs="
+    "version": "10.0.15",
+    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.15",
-    "hash": "sha256-p1ilUJEqSUSAx3mlTmMm6Jh3A9QvjL+L5D34wugbWIc="
+    "version": "9.0.23",
+    "hash": "sha256-u250lh2Gp+VJBlJMhQ0Jpp3RQy1qVXxTPJHo1TDZRxQ="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.14",
-    "hash": "sha256-M1hJpHmjvFYvxl2PgdsS411Cpvk7+XILO87k0nY6+uc="
+    "version": "10.0.15",
+    "hash": "sha256-EZmK7c5qcqiW8t2zIi8XNFhXKq4ef+4UOoZ7k6q5L/A="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -661,8 +651,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.14",
-    "hash": "sha256-8u1dXFbG/Uzw5CN9oSHnbz0Ukulj83eW1cXi3Gh+7iw="
+    "version": "10.0.15",
+    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -671,8 +661,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.15",
-    "hash": "sha256-t5zLMH4Vkmuufk53RX0K/sHo7Yy16TuUd8fUd6de0N8="
+    "version": "9.0.23",
+    "hash": "sha256-obLdZiXA8hIRrlOr0+QThfnYFRwVszkMXnfCQx+i+zc="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
@@ -716,8 +706,8 @@
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.12.2",
-    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
+    "version": "2.13.0",
+    "hash": "sha256-83e1TBWbfn9H6FhzkGZsud/4u05Vr4LE7byQ0cDS+UM="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -726,8 +716,8 @@
   },
   {
     "pname": "MudBlazor",
-    "version": "9.12.0",
-    "hash": "sha256-mc6j6iM1yMmOr3nPxCDfMS91/imtjU3tHHQXJbnBz9Y="
+    "version": "9.14.0",
+    "hash": "sha256-MON+mJwZJf2MK60lCf8GEIrfIVneeljTmyXPWWXiCjY="
   },
   {
     "pname": "MySqlConnector",
@@ -746,23 +736,23 @@
   },
   {
     "pname": "NCalc.Core",
-    "version": "7.2.0",
-    "hash": "sha256-/ThIsEol1VpuxSvQRRVEOGZSfvjsjQzcpNqoW49M9Gw="
+    "version": "7.4.0",
+    "hash": "sha256-p4FGAlbPANQv4Xf9MxH7G6RQOgT/9YNRgv8CTQS5K2s="
   },
   {
     "pname": "NCalc.Domain",
-    "version": "7.2.0",
-    "hash": "sha256-6gQVvyWXg8nQt5JIYEoQ7IO52+HvWdEa0DNJDqCmR54="
+    "version": "7.4.0",
+    "hash": "sha256-q/RUdf/irKMM5IrN0vk6vc1ADBsFL7kRv9ZS/7vdmzA="
   },
   {
     "pname": "NCalc.Parser",
-    "version": "7.2.0",
-    "hash": "sha256-vvCVWbIkzwzMBALXetEGbMA3Ln8wzo03akdG44GJ1Qs="
+    "version": "7.4.0",
+    "hash": "sha256-Oc/nzYfbwztF9yP9pJW3bsvjTLHMhLK0qxafiwoBoYY="
   },
   {
     "pname": "NCalcSync",
-    "version": "7.2.0",
-    "hash": "sha256-afLKSD6FYV66tKe4KBqwK6/eA9tWrqIlHk4bs27nE0s="
+    "version": "7.4.0",
+    "hash": "sha256-cWOgMyhw/tBDodX9Tv3kV1WkXL8GKKxAjrNwzZ0qzhY="
   },
   {
     "pname": "NETStandard.Library",
@@ -809,11 +799,6 @@
     "version": "4.0.2",
     "hash": "sha256-zKUKBDhECdRro0GgmaGZyMiblRziyCUl+a7BOq046J0="
   },
-  {
-    "pname": "Parlot",
-    "version": "1.5.9",
-    "hash": "sha256-3JiGimIhVtTEtA3/VunjdO3XkPrG++4GKVasupZoOow="
-  },
   {
     "pname": "Pomelo.EntityFrameworkCore.MySql",
     "version": "9.0.0",
@@ -821,38 +806,38 @@
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "9.0.0",
-    "hash": "sha256-SliRkKtSAj6cn9uxuMEj3f+ZMBPiZgHnQUF37OHXHl8="
+    "version": "10.0.0",
+    "hash": "sha256-4iITJ7GWgvvPtQEqA7YvX4y8HA7dU4ghRUUt2YUMOsY="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "9.0.0",
-    "hash": "sha256-9GoFS32WeS3xWJAUKPvJMPELzlIUce9aoUzBf6RPU1o="
+    "version": "10.0.0",
+    "hash": "sha256-mB2giMLnLjro7VEPe8VN3ByyI/C53dzyb9t2Ggat6Rk="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "9.0.0",
-    "hash": "sha256-gMne0jrJ2rvdSde3PUAJBvouN1Fxf4625wAmmI5nKX0="
+    "version": "10.0.0",
+    "hash": "sha256-PwBaXmHUuDm3O+KqL59rZWPYZRuipYslB04YFK6t6xg="
   },
   {
     "pname": "Refit",
-    "version": "16.4.0",
-    "hash": "sha256-v1XIvaWZn6bYVZ0rOjdOWygvVOzJ4ZhmnDpA6yEcy3w="
+    "version": "17.0.0",
+    "hash": "sha256-QMjET5/rt1Qos7zT0/K3eSHxHBKaaakuphAvP4kaCg8="
   },
   {
     "pname": "Refit.HttpClientFactory",
-    "version": "16.4.0",
-    "hash": "sha256-1dFRTjbcpMou6idWpINjcQZhMHu8JE1Vxaj6DwsiLNA="
+    "version": "17.0.0",
+    "hash": "sha256-fP0foX6u9WVD0Tob4blnSNerXzlLlVAQBa/0LaWhBYY="
   },
   {
     "pname": "Refit.Newtonsoft.Json",
-    "version": "16.4.0",
-    "hash": "sha256-NspdUI1G/O7OjCLHeLtMFvHdmz7g7ux4Il0es5DBS/k="
+    "version": "17.0.0",
+    "hash": "sha256-Zlme9y/4iY81pNTzTu+QR3EmrkXrCnhRBzeAEbFJ1p8="
   },
   {
     "pname": "Refit.Xml",
-    "version": "16.4.0",
-    "hash": "sha256-ENyZgWtNOlLUzMytnRc2vvsSm4inqAe5yk6lj34PTto="
+    "version": "17.0.0",
+    "hash": "sha256-urHhdoCR3zy0tXMALDvoyAs3hJeo0AxyP0Ljn7uBN/k="
   },
   {
     "pname": "RichTextKit.Stbear",
@@ -861,13 +846,13 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.18.5",
-    "hash": "sha256-qQRD8vf1qu/7iqkssnFqn8gzbxWJl0v6CBNCXxbjsIk="
+    "version": "3.1.1",
+    "hash": "sha256-594ElnI33UUCWLjFZ4asCq6pzz0xEI8bjQjZnhmpyqA="
   },
   {
     "pname": "Scriban.Signed",
-    "version": "7.5.3",
-    "hash": "sha256-GvEer5RCRevBZ9AJGzfE4dUrznobUPHQDzjWt6nTOmI="
+    "version": "7.6.1",
+    "hash": "sha256-d9GFCGeuZvi1/zGjY8UZv/lwXTX4syYYEzs5AZi1T0I="
   },
   {
     "pname": "Serilog",
@@ -946,8 +931,8 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.154.0",
-    "hash": "sha256-Wld8lL7KdxdcR5UDr+e8jYtLnngUdot9cz7mqMaWqzo="
+    "version": "4.157.0",
+    "hash": "sha256-79FtP4/5ZfbN0fZvvUIrmYW3iyLaOrXRDF6rO0DPMyc="
   },
   {
     "pname": "SkiaSharp.HarfBuzz",
@@ -961,18 +946,18 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.154.0",
-    "hash": "sha256-ZixzUQd8TscVk8T22564n2edJPdR2yD19GFeirL2UO4="
+    "version": "4.157.0",
+    "hash": "sha256-mzHCNQr95zVS3TkIkaILt5D5WAuYkO9Arq8n7ljobC8="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.154.0",
-    "hash": "sha256-3GSWrYQ6H7wZxfHdocQRTXLHFL6tvYwHY8+efqw+FgA="
+    "version": "4.157.0",
+    "hash": "sha256-3nguQMsn0RgF2aTEYe5UCr3knFXdZ1OZgVrhcjPROLk="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.154.0",
-    "hash": "sha256-7HFSLXY3E/k/f+fbqQE3wuQz+K9xZQvPJluTvAp+Hpc="
+    "version": "4.157.0",
+    "hash": "sha256-8LX0jWOxVN3dBtSrjrVVL5t5IhTMFpGsU0RfLTJPGg0="
   },
   {
     "pname": "SQLite",
@@ -981,8 +966,8 @@
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.10",
-    "hash": "sha256-kZIWjH/TVTXRIsHPZSl7zoC4KAMBMWmgFYGLrQ15Occ="
+    "version": "2.1.13",
+    "hash": "sha256-iaIW+AWdCcq8tFq3WsLxgLczMjwn1Bz5qYHcX1tcbA8="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
@@ -999,6 +984,11 @@
     "version": "2.1.10",
     "hash": "sha256-gpZcYwiJVCVwCyJu0R6hYxyMB39VhJDmYh9LxcIVAA8="
   },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.13",
+    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
+  },
   {
     "pname": "SQLitePCLRaw.core",
     "version": "3.0.5",
@@ -1021,8 +1011,8 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.14",
-    "hash": "sha256-JtMJJZrE/8x2CS8PVklFnnfzIUM5D5gBmuI7bSxZJmc="
+    "version": "3.0.0",
+    "hash": "sha256-IUyPqqs9vmAJ1g00zXoJP3WM8qFiKOALwp/u7dEI/UE="
   },
   {
     "pname": "System.Composition",
@@ -1091,18 +1081,18 @@
   },
   {
     "pname": "Testably.Abstractions",
-    "version": "10.4.0",
-    "hash": "sha256-qLPZADsOH6zlCC0fbCdYyINVMPCfkU/JCz/MeyRI9Fs="
+    "version": "11.0.0",
+    "hash": "sha256-R3XT+muX/ne5i3HECFmJ5UrKSYqPVbkaCcYW/urTvqA="
   },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
-    "version": "10.4.0",
-    "hash": "sha256-J5HDHSte+wKZIrVFfP71rjLsN8+jWJCmShX/S2kMiPI="
+    "version": "11.0.0",
+    "hash": "sha256-GQ8L3gA1piqIoT4xZp5scJloptdG+3oejbKX8r6mPaE="
   },
   {
     "pname": "Testably.Abstractions.Interface",
-    "version": "10.4.0",
-    "hash": "sha256-xxDNZQ/2ZfnmZpopoPN1ytgHvf1eLH9Y39yHbdZll6w="
+    "version": "11.0.0",
+    "hash": "sha256-8an6e8aK7L+Iu/dmQb0dXDVlQ1jymB92GdYIByUGUE4="
   },
   {
     "pname": "TimeSpanParserUtil",
@@ -1111,8 +1101,8 @@
   },
   {
     "pname": "TimeZoneConverter",
-    "version": "8.0.0",
-    "hash": "sha256-FkhhXx0JNFqRTs1oDeef57wAXqBheZpJhbM60S0AyfI="
+    "version": "8.0.1",
+    "hash": "sha256-soL30bBoCvBz5gxqY7wnUzTV9957O9HRCDQupRNvhTs="
   },
   {
     "pname": "VueCliMiddleware",
@@ -1121,8 +1111,8 @@
   },
   {
     "pname": "WebMarkupMin.Core",
-    "version": "2.23.0",
-    "hash": "sha256-n4ScqaGP7fJRxUdUm3O6i2ype5VdD2n79Ys6UDyTn7A="
+    "version": "2.24.1",
+    "hash": "sha256-LNyRSOnALc7cEeasDanUj+qxb802/y/XucYju6hWGd0="
   },
   {
     "pname": "Winista.MimeDetect",
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 284a1884757c..6d9dda11ebd3 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.11.6";
+  version = "26.14.0";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-Z6kvKPiEc3YQPexZ0U30crgSt2HC3nDhlFpw/6KosQU=";
+    sha256 = "sha256-nyTFt5001pUQxJwM9huIVU67lNMdGGqu9A0rfYS1Czk=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
