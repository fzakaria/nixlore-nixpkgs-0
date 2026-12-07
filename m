From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.14.0 -> 26.15.0
Date: Mon, 07 Dec 2026 18:37:25 +0000
Message-ID: <598875.patch.156ed52dfffd@nixpkgs.nixlore.dev>
In-Reply-To: <598875@nixpkgs.nixlore.dev>
References: <598875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598875/commits/156ed52dfffdccd204c5e4b656ea048184a50eef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 259 ++++++++++-------------
 pkgs/by-name/er/ersatztv/package.nix     |   4 +-
 2 files changed, 114 insertions(+), 149 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 320f88995826..6606937f722d 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -66,18 +66,18 @@
   },
   {
     "pname": "EFCore.BulkExtensions.Core",
-    "version": "9.0.2",
-    "hash": "sha256-WwHyDErRjLabXvNS9iv5J+b6SSfiGjwYqNw/IicNZZk="
+    "version": "10.0.2",
+    "hash": "sha256-bGtFOS3Tz+XZN3aHvGMEmyuACIpvot5g3OUPFh0fsBo="
   },
   {
     "pname": "EFCore.BulkExtensions.MySql",
-    "version": "9.0.2",
-    "hash": "sha256-OGeMAD5dSyrRMqFCkYjlL0VAiA4K362F5mrM3T6lCEI="
+    "version": "10.0.2",
+    "hash": "sha256-xf8iIwNAz5OzWNk633iciSK8J+UB4/gf9gBjJo5CBB4="
   },
   {
     "pname": "EFCore.BulkExtensions.Sqlite",
-    "version": "9.0.2",
-    "hash": "sha256-o8a71L1izt1bRZtZmc1RWfX7eQqzRsPRintoGS0oDT0="
+    "version": "10.0.2",
+    "hash": "sha256-F8XZjP5xERcdJ77ykpNgwHqxWmPGI71b0QjIJk5sw40="
   },
   {
     "pname": "Elastic.Clients.Elasticsearch",
@@ -94,11 +94,6 @@
     "version": "1.1.0",
     "hash": "sha256-2MqpHzRgFIrOUrhKRbhFGBXRcWZibWob5Gxmu1HZAA4="
   },
-  {
-    "pname": "ExtendedNumerics.BigDecimal",
-    "version": "3003.2.0.161",
-    "hash": "sha256-uuzpMKg1Rtbjolcdo6D+pGJKvybGNKlEVe17l3McHpw="
-  },
   {
     "pname": "FluentValidation",
     "version": "12.2.0",
@@ -176,8 +171,8 @@
   },
   {
     "pname": "Jint",
-    "version": "4.18.0",
-    "hash": "sha256-lzxukodT/wGlW0K950epNGErDALwn6P4uc9jkLS1luI="
+    "version": "4.18.1",
+    "hash": "sha256-6SkOu0MTpOaaPBJvSZusngUceqdFPc9+s8RTiQluMPE="
   },
   {
     "pname": "Json.More.Net",
@@ -311,108 +306,103 @@
   },
   {
     "pname": "Microsoft.Build.Framework",
-    "version": "16.10.0",
-    "hash": "sha256-Sj41LE1YQ/NfOdiDf5YnZgWSwGOzQ2uVvP1LgF/HSJ0="
+    "version": "17.11.31",
+    "hash": "sha256-YS4oASrmC5dmZrx5JPS7SfKmUpIJErlUpVDsU3VrfFE="
   },
   {
     "pname": "Microsoft.Build.Framework",
-    "version": "17.8.43",
-    "hash": "sha256-leB3BeFiEW80loMANJRgtUSCbHMamTXEcLlTAOgHTS8="
-  },
-  {
-    "pname": "Microsoft.Build.Locator",
-    "version": "1.7.8",
-    "hash": "sha256-VhZ4jiJi17Cd5AkENXL1tjG9dV/oGj0aY67IGYd7vNs="
+    "version": "18.0.2",
+    "hash": "sha256-fO31KAdDs2J0RUYD1ov9UB3ucsbALan7K0YdWW+yg7A="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "3.3.4",
-    "hash": "sha256-qDzTfZBSCvAUu9gzq2k+LOvh6/eRvJ9++VCNck/ZpnE="
+    "version": "3.11.0",
+    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "4.8.0",
-    "hash": "sha256-3IEinVTZq6/aajMVA8XTRO3LTIEt0PuhGyITGJLtqz4="
+    "version": "5.0.0",
+    "hash": "sha256-g4ALvBSNyHEmSb1l5TFtWW7zEkiRmhqLx4XWZu9sr2U="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "4.8.0",
-    "hash": "sha256-MmOnXJvd/ezs5UPcqyGLnbZz5m+VedpRfB+kFZeeqkU="
+    "version": "5.0.0",
+    "hash": "sha256-ctBCkQGFpH/xT5rRE3xibu9YxPD108RuC4a4Z25koG8="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
-    "version": "4.8.0",
-    "hash": "sha256-WNzc+6mKqzPviOI0WMdhKyrWs8u32bfGj2XwmfL7bwE="
+    "version": "5.0.0",
+    "hash": "sha256-yWVcLt/f2CouOfFy966glGdtSFy+RcgrU1dd9UtlL/Q="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
-    "version": "4.8.0",
-    "hash": "sha256-X8R4SpWVO/gpip5erVZf5jCCx8EX3VzIRtNrQiLDIoM="
+    "version": "5.0.0",
+    "hash": "sha256-Bir5e1gEhgQQ6upQmVKQHAKLRfenAu60DAzNupNnZsQ="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Workspaces.MSBuild",
-    "version": "4.8.0",
-    "hash": "sha256-hxpMKC6OF8OaIiSZhAgJ+Rw7M8nqS6xHdUURnRRxJmU="
+    "version": "5.0.0",
+    "hash": "sha256-+58+iqTayTiE0pDaog1U8mjaDA8bNNDLA8gjCQZZudo="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "9.0.23",
-    "hash": "sha256-DAeiXR3ScR2JJY38Q0JMIMhfa3SCdEA00UyhlPXy9Ak="
+    "version": "10.0.15",
+    "hash": "sha256-VkeQmBIbfQ/rL+0RvsR0a5rkrhQQYB7LSpVMC4n5N8M="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "9.0.9",
-    "hash": "sha256-lNMizqJQQgW49SxgGNh68us1PI5x2XTjLussuNGmC+c="
+    "version": "10.0.3",
+    "hash": "sha256-Ecxts7BdUk0gJhoJdAKsCc3+T++qBEOwEUhh1pMYsq8="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "9.0.23",
-    "hash": "sha256-MC7clsK7wQ2gIu4HgESRgy2/HFaEm2wSIU/uYSOQPY4="
+    "version": "10.0.15",
+    "hash": "sha256-uCkN9EleygFbz+2KXI/gUY3wSEzs6sTB6Kg5YoEe+K4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "9.0.23",
-    "hash": "sha256-haxLf2VYiA9axDcZMpWyOgGNLep+sVQCLMa+CxUM41E="
+    "version": "10.0.15",
+    "hash": "sha256-acApi+wqAxIjaWYw7yJEZNWHITACPyKb9X5159QiQoQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "9.0.23",
-    "hash": "sha256-UKrEg7NaqR6jCuVK/2gnhvagrpUwsnXqB8TguyHQk/s="
+    "version": "10.0.15",
+    "hash": "sha256-wHUXVh6QaGQHME7IgUB6aoODVN65ykTYebUogDq96kc="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "9.0.23",
-    "hash": "sha256-oDmn2laKQODfZBe2RObZzzNfTi9ABkTllOF6JyAZQBo="
+    "version": "10.0.15",
+    "hash": "sha256-z619Q8nuCZ+OUZATaGdiKGsiSdRUPPyvUkzHROgH2VA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "9.0.0",
-    "hash": "sha256-b7YR7J6mv7IN0+TQIIm6xKw4heEPol0dLDgxVHAUu7s="
+    "version": "10.0.14",
+    "hash": "sha256-Ra56SY6M7ANJtS07ND72T4rQRWgEEkIJdD9Oow4YY70="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "9.0.23",
-    "hash": "sha256-6LJQI5+1Gt3l5b6TbtTMnIWts/jUjFzjtGUDKbRorIg="
+    "version": "10.0.15",
+    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "9.0.9",
-    "hash": "sha256-+d6w+XBbQCbKRDGS2s7be4NlGnvLpAEWp6tN6RNcEpE="
+    "version": "10.0.3",
+    "hash": "sha256-R7drIYehRV6c3W3VV7JHs9w6kwqFvkM83IkcaX82sDM="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "9.0.23",
-    "hash": "sha256-ERi+ruE0NlrADDLXGq12+nP+z/gLEkGd+kpnpkupO40="
+    "version": "10.0.15",
+    "hash": "sha256-xvqb98QTbi9Zze1x7aqPI0KOzzcDw/7lOHWHtbAc9z4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "9.0.23",
-    "hash": "sha256-DOCUD6Uc3fctOjduYLRm1So6Jizc42b82GQ6oN/dlLA="
+    "version": "10.0.15",
+    "hash": "sha256-7HL4sYgqu4AXxzwz6ZvJfFjqujagsBwzrhJcKr9cQUY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "9.0.9",
-    "hash": "sha256-fJof6vNwfUynNsVuutVIlCjVVXETqALT4mYOvhf7Dfc="
+    "version": "10.0.3",
+    "hash": "sha256-12l/0Uasx7CIy4kOfYp45+7vclMQska9B1QOa8KXLP8="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
@@ -424,11 +414,6 @@
     "version": "10.0.15",
     "hash": "sha256-qENGEykyG7eP45gv2AI2heR+B7oj84uvdnOCPkvmmxY="
   },
-  {
-    "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "9.0.23",
-    "hash": "sha256-9t6qeEIlFOCtDmwQcdbubQf+f/dEXZ3+4HAjC6Dw5/8="
-  },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
     "version": "10.0.15",
@@ -436,13 +421,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "9.0.23",
-    "hash": "sha256-Jt7wwhgh24rtba+ioBQxf2GB4VN8NFCWnTx4wFuXaB0="
-  },
-  {
-    "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "9.0.9",
-    "hash": "sha256-Vd64P8RygTRObuy+R0htLqLZK6d4gogKfoC7eR9c1JQ="
+    "version": "10.0.3",
+    "hash": "sha256-/cBKAviTVF/dJwr0BRLydjj5t5QqAKNrK0aTNcJuYxE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -461,18 +441,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-4eBpDkf7MJozTZnOwQvwcfgRKQGcNXe0K/kF+h5Rl8o="
+    "version": "10.0.3",
+    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.23",
-    "hash": "sha256-dxhhG9nEgiMi7HHWd1GDLRinL2YAyRODAKkHkARYyXw="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.9",
-    "hash": "sha256-Qmi+ftu17qqVVHJ+SgKvLrXCHJDrP5h4ZgTflgDWgzc="
+    "version": "8.0.0",
+    "hash": "sha256-4eBpDkf7MJozTZnOwQvwcfgRKQGcNXe0K/kF+h5Rl8o="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
@@ -496,8 +471,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "9.0.23",
-    "hash": "sha256-NzNb0ojfTaExok5jIW+iT4PjuugYU9OoNCYD8/QTLak="
+    "version": "9.0.0",
+    "hash": "sha256-dAH52PPlTLn7X+1aI/7npdrDzMEFPMXRv4isV1a+14k="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -514,11 +489,6 @@
     "version": "8.0.2",
     "hash": "sha256-UfLfEQAkXxDaVPC7foE/J3FVEXd31Pu6uQIhTic3JgY="
   },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.23",
-    "hash": "sha256-2vDKHRwGwdbPiMWRqg1/aWJmmXhnX68F5VJCAW/Ya3k="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
     "version": "10.0.0",
@@ -526,13 +496,13 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.23",
-    "hash": "sha256-fU+pA65sRbU+507kHpZU3c6VhhwNpmn6R0uth0BqQQA="
+    "version": "10.0.15",
+    "hash": "sha256-LfBdgu4u7ipcqmrxrUxj5ucXIv0rNC6mmIeecf4xgFE="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.9",
-    "hash": "sha256-0ygY8JLOIKuYFwwdVCtDl8/8fV5IC9JgivfzXsjXXsI="
+    "version": "10.0.3",
+    "hash": "sha256-POtUG/zLdDBUOI4nJx+/nHtAHcSy7ziyK1A8QZ6zmTc="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
@@ -586,24 +556,19 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "9.0.23",
-    "hash": "sha256-P4j2H8qkCLWPERqRew7uL+N0aKPNNqKnRugLCGsS2gI="
+    "version": "10.0.3",
+    "hash": "sha256-UmpmoOaxBJlm4FL6pGtRXKK+8YYj5hE/59ox2vGZl+A="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "9.0.9",
-    "hash": "sha256-NdiJIyXqS4+uE/UPDxLfPt3qCvmapTBVuP3jUcsBb74="
+    "version": "9.0.0",
+    "hash": "sha256-kR16c+N8nQrWeYLajqnXPg7RiXjZMSFLnKLEs4VfjcM="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "10.0.0",
     "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
   },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
-  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "10.0.15",
@@ -621,8 +586,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.23",
-    "hash": "sha256-TEp4kzviAojmeonfJczwzNbvQqjZ12pWhGzwv0fQTG0="
+    "version": "9.0.0",
+    "hash": "sha256-iBTs9twjWXFeERt4CErkIIcoJZU1jrd1RWCI8V5j7KU="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -636,8 +601,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.23",
-    "hash": "sha256-u250lh2Gp+VJBlJMhQ0Jpp3RQy1qVXxTPJHo1TDZRxQ="
+    "version": "9.0.0",
+    "hash": "sha256-DT5euAQY/ItB5LPI8WIp6Dnd0lSvBRP35vFkOXC68ck="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
@@ -661,8 +626,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.23",
-    "hash": "sha256-obLdZiXA8hIRrlOr0+QThfnYFRwVszkMXnfCQx+i+zc="
+    "version": "9.0.0",
+    "hash": "sha256-ZNLusK1CRuq5BZYZMDqaz04PIKScE2Z7sS2tehU7EJs="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
@@ -709,6 +674,16 @@
     "version": "2.13.0",
     "hash": "sha256-83e1TBWbfn9H6FhzkGZsud/4u05Vr4LE7byQ0cDS+UM="
   },
+  {
+    "pname": "Microsoft.VisualStudio.SolutionPersistence",
+    "version": "1.0.52",
+    "hash": "sha256-KZGPtOXe6Hv8RrkcsgoLKTRyaCScIpQEa2NhNB3iOXw="
+  },
+  {
+    "pname": "Microting.EntityFrameworkCore.MySql",
+    "version": "10.0.14",
+    "hash": "sha256-MWhJe9gq1vkxcN4+Of3/kSyYkIlGnJfmUcIw2EStkA4="
+  },
   {
     "pname": "Mono.TextTemplating",
     "version": "3.0.0",
@@ -719,11 +694,6 @@
     "version": "9.14.0",
     "hash": "sha256-MON+mJwZJf2MK60lCf8GEIrfIVneeljTmyXPWWXiCjY="
   },
-  {
-    "pname": "MySqlConnector",
-    "version": "2.4.0",
-    "hash": "sha256-vymVoL1G3Ia+mR7L3wcHwvvqL+2Xd9qJxsWBuJ7xiVs="
-  },
   {
     "pname": "MySqlConnector",
     "version": "2.6.2",
@@ -736,23 +706,23 @@
   },
   {
     "pname": "NCalc.Core",
-    "version": "7.4.0",
-    "hash": "sha256-p4FGAlbPANQv4Xf9MxH7G6RQOgT/9YNRgv8CTQS5K2s="
+    "version": "7.5.0",
+    "hash": "sha256-3aZ0pP4CqyAR1Gl8oDiKSzWMAs1ppWx/Pm4L/y57XTE="
   },
   {
     "pname": "NCalc.Domain",
-    "version": "7.4.0",
-    "hash": "sha256-q/RUdf/irKMM5IrN0vk6vc1ADBsFL7kRv9ZS/7vdmzA="
+    "version": "7.5.0",
+    "hash": "sha256-SJx9PFpnWPZ3HeLSqxlo78Z1GAXWjlI1YZ/wa9y1tIM="
   },
   {
     "pname": "NCalc.Parser",
-    "version": "7.4.0",
-    "hash": "sha256-Oc/nzYfbwztF9yP9pJW3bsvjTLHMhLK0qxafiwoBoYY="
+    "version": "7.5.0",
+    "hash": "sha256-AQVh2Qf7qivD02Gr1ZLX9BKSjOoXOujPQmWhAMg8mL4="
   },
   {
     "pname": "NCalcSync",
-    "version": "7.4.0",
-    "hash": "sha256-cWOgMyhw/tBDodX9Tv3kV1WkXL8GKKxAjrNwzZ0qzhY="
+    "version": "7.5.0",
+    "hash": "sha256-92+kJSkT8iA5ny0FigSBSeloJ2j17U+MvcD3/JySqzU="
   },
   {
     "pname": "NETStandard.Library",
@@ -799,11 +769,6 @@
     "version": "4.0.2",
     "hash": "sha256-zKUKBDhECdRro0GgmaGZyMiblRziyCUl+a7BOq046J0="
   },
-  {
-    "pname": "Pomelo.EntityFrameworkCore.MySql",
-    "version": "9.0.0",
-    "hash": "sha256-HGWV09tzY87vvMK6E9/83RPnG0yYVBckaJs6JqF2/zs="
-  },
   {
     "pname": "ReactiveUI.Disposables",
     "version": "10.0.0",
@@ -846,8 +811,8 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "3.1.1",
-    "hash": "sha256-594ElnI33UUCWLjFZ4asCq6pzz0xEI8bjQjZnhmpyqA="
+    "version": "3.2.1",
+    "hash": "sha256-nAfXgJJA5XictVd1ZoVEaS+p7vBFpvUJfQakdNlGCrU="
   },
   {
     "pname": "Scriban.Signed",
@@ -981,8 +946,8 @@
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.10",
-    "hash": "sha256-gpZcYwiJVCVwCyJu0R6hYxyMB39VhJDmYh9LxcIVAA8="
+    "version": "2.1.11",
+    "hash": "sha256-s/fxEoYlNf9c2C4HZueMzPCBvpiViDVlSpg7epB0GXY="
   },
   {
     "pname": "SQLitePCLRaw.core",
@@ -1016,33 +981,33 @@
   },
   {
     "pname": "System.Composition",
-    "version": "7.0.0",
-    "hash": "sha256-YjhxuzuVdAzRBHNQy9y/1ES+ll3QtLcd2o+o8wIyMao="
+    "version": "9.0.0",
+    "hash": "sha256-FehOkQ2u1p8mQ0/wn3cZ+24HjhTLdck8VZYWA1CcgbM="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "7.0.0",
-    "hash": "sha256-3s52Dyk2J66v/B4LLYFBMyXl0I8DFDshjE+sMjW4ubM="
+    "version": "9.0.0",
+    "hash": "sha256-a7y7H6zj+kmYkllNHA402DoVfY9IaqC3Ooys8Vzl24M="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "7.0.0",
-    "hash": "sha256-N4MkkBXSQkcFKsEdcSe6zmyFyMmFOHmI2BNo3wWxftk="
+    "version": "9.0.0",
+    "hash": "sha256-tw4vE5JRQ60ubTZBbxoMPhtjOQCC3XoDFUH7NHO7o8U="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "7.0.0",
-    "hash": "sha256-7liQGMaVKNZU1iWTIXvqf0SG8zPobRoLsW7q916XC3M="
+    "version": "9.0.0",
+    "hash": "sha256-oOxU+DPEEfMCuNLgW6wSkZp0JY5gYt44FJNnWt+967s="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "7.0.0",
-    "hash": "sha256-Oo1BxSGLETmdNcYvnkGdgm7JYAnQmv1jY0gL0j++Pd0="
+    "version": "9.0.0",
+    "hash": "sha256-AyIe+di1TqwUBbSJ/sJ8Q8tzsnTN+VBdJw4K8xZz43s="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "7.0.0",
-    "hash": "sha256-6ZzNdk35qQG3ttiAi4OXrihla7LVP+y2fL3bx40/32s="
+    "version": "9.0.0",
+    "hash": "sha256-F5fpTUs3Rr7yP/NyIzr+Xn5NdTXXp8rrjBnF9UBBUog="
   },
   {
     "pname": "System.Configuration.ConfigurationManager",
@@ -1081,18 +1046,18 @@
   },
   {
     "pname": "Testably.Abstractions",
-    "version": "11.0.0",
-    "hash": "sha256-R3XT+muX/ne5i3HECFmJ5UrKSYqPVbkaCcYW/urTvqA="
+    "version": "11.1.0",
+    "hash": "sha256-tx2YeHOMbcHc75axSptdvO5hg1s/F5NLZ1uQB1oAsFQ="
   },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
-    "version": "11.0.0",
-    "hash": "sha256-GQ8L3gA1piqIoT4xZp5scJloptdG+3oejbKX8r6mPaE="
+    "version": "11.1.0",
+    "hash": "sha256-tpB+O7BiQEMXqkbsXt+dl4YSzXQgcwn4qfkGoukcX/E="
   },
   {
     "pname": "Testably.Abstractions.Interface",
-    "version": "11.0.0",
-    "hash": "sha256-8an6e8aK7L+Iu/dmQb0dXDVlQ1jymB92GdYIByUGUE4="
+    "version": "11.1.0",
+    "hash": "sha256-d1kvy+DBAITH4O8LrMQwdrgQUolICW4evMuVgiBQYeE="
   },
   {
     "pname": "TimeSpanParserUtil",
@@ -1111,8 +1076,8 @@
   },
   {
     "pname": "WebMarkupMin.Core",
-    "version": "2.24.1",
-    "hash": "sha256-LNyRSOnALc7cEeasDanUj+qxb802/y/XucYju6hWGd0="
+    "version": "2.24.2",
+    "hash": "sha256-o0aMf9dLSIlUj4raqz6e+kz0p5x4LvbnK8+alo0tA3Y="
   },
   {
     "pname": "Winista.MimeDetect",
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 6d9dda11ebd3..bc3d9982ec56 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.14.0";
+  version = "26.15.0";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-nyTFt5001pUQxJwM9huIVU67lNMdGGqu9A0rfYS1Czk=";
+    sha256 = "sha256-BPa0nh6g9B3xPBrKqH9vPWyuXy/4x140TITVyF4DzCw=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
