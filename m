From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archisteamfarm: 6.3.10.6 -> 6.3.11.7
Date: Wed, 04 Nov 2026 11:37:18 +0000
Message-ID: <583158.patch.f6cee118debb@nixpkgs.nixlore.dev>
In-Reply-To: <583158@nixpkgs.nixlore.dev>
References: <583158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583158/commits/f6cee118debbffa02d5d3eef53b3070a763ab98e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JustArchiNET/ArchiSteamFarm/compare/6.3.10.6...6.3.11.7

Changelog: https://github.com/JustArchiNET/ArchiSteamFarm/releases/tag/6.3.11.7
(cherry picked from commit 82bf62759cc7a59a65909175af3f60e532e84b70)
---
 pkgs/by-name/ar/archisteamfarm/deps.json      | 187 +++++++++---------
 pkgs/by-name/ar/archisteamfarm/package.nix    |   4 +-
 .../ar/archisteamfarm/web-ui/default.nix      |   6 +-
 3 files changed, 96 insertions(+), 101 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/deps.json b/pkgs/by-name/ar/archisteamfarm/deps.json
index f231e4b4015c..0a656462d05e 100644
--- a/pkgs/by-name/ar/archisteamfarm/deps.json
+++ b/pkgs/by-name/ar/archisteamfarm/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.8.2",
-    "hash": "sha256-sxS0JrUjD7nl0YHHgISh07iwZWFRhZhYXc6bwZYxT3c="
+    "version": "1.8.6",
+    "hash": "sha256-mwlYgLKSPFllosNSqik8+Yhr7ezZL6NI0wfUK6obsI0="
   },
   {
     "pname": "CryptSharpStandard",
@@ -281,8 +281,8 @@
   },
   {
     "pname": "Markdig.Signed",
-    "version": "1.4.0",
-    "hash": "sha256-hyp/8Zu++XuyWPMTQF0M2477BxP1AB3nHOvRIO0xKeQ="
+    "version": "1.5.0",
+    "hash": "sha256-TIVT4p+xBuxXpz63/6F8u3b2wmFDHwzSaPZDIOuvsPY="
   },
   {
     "pname": "Microsoft.ApplicationInsights",
@@ -291,8 +291,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.12",
-    "hash": "sha256-wgFQ5FKNBHSL2RH/mXaOLbLMdL2IryDyC9bKDXL3w+U="
+    "version": "10.0.14",
+    "hash": "sha256-apfyJFWq5DvIZkcs8dTP3LxNZSCRwYfwKgIpbeM69g8="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -306,8 +306,8 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.9.0",
-    "hash": "sha256-fubaxGJ8F22BnbJGfx9B7DVZcKPqHopri6eD6gcvwz0="
+    "version": "18.10.1",
+    "hash": "sha256-j6kLSrn2sJA6sUf+tcDAfwI9maDTjU5+xZl7qd+5pEA="
   },
   {
     "pname": "Microsoft.DiaSymReader",
@@ -426,78 +426,83 @@
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.9.0",
-    "hash": "sha256-PBkxJ1SimRYLr8sZIQTFdxmEnwVYmzrl/tLiHbz09bA="
+    "version": "18.10.1",
+    "hash": "sha256-12rO5bWnSE7xdrZg4zgRxu8/M4vUdR46ov0xiz2y/P4="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.12.0",
-    "hash": "sha256-B42H4dhWZye4EID+Xr6X8jh5n0XcNwncX6iShkyiKic="
+    "version": "2.12.2",
+    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
   },
   {
     "pname": "Microsoft.Testing.Extensions.CodeCoverage",
-    "version": "18.11.0",
-    "hash": "sha256-bZzK3uQ9rDhkMonxKyRJRipZqMhS3b8gbLnLA6IWeG4="
+    "version": "18.12.0",
+    "hash": "sha256-xwmLEr1Ykr9yRFJ5BWQk2omwOFlbvso2AYa4J/Vbstk="
   },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "2.4.1",
-    "hash": "sha256-WTwczmEqomSSPBiwqQbnfplwPIXiNf0q03Kr3+DPhbc="
+    "version": "2.5.1",
+    "hash": "sha256-oUfepzPeFMcOISetmTpWPKNSytXI6TCrpyf+TATzjZQ="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport",
-    "version": "2.4.1",
-    "hash": "sha256-jJTmZLMfIYFtVWqJ/tOlwj9ZSbxozu4HGb2+WWtTdpQ="
+    "version": "2.5.1",
+    "hash": "sha256-9dN+yqs/StFA6GU5y/qVgVrGJ3P7K/08GiNeFTPO1g4="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "2.4.1",
-    "hash": "sha256-mLii6ywdg2ASiOl7GwWrTwqSsDTC8ehsStnECwGkV2Y="
+    "version": "2.5.1",
+    "hash": "sha256-RSOwqSdDpTOZzb1UpG3XtEH7gC5RSzIxO3eNsMHQdLs="
   },
   {
     "pname": "Microsoft.Testing.Platform",
-    "version": "2.4.0",
-    "hash": "sha256-Um9VdHBy6PrIbz7k6MXqnQjgc2F1X9Z3PbPu7VKqabQ="
+    "version": "2.5.0",
+    "hash": "sha256-vvvLgXpz5YwxPULRvlE7HCzu21pnLqPlqg/64vLucAQ="
   },
   {
     "pname": "Microsoft.Testing.Platform",
-    "version": "2.4.1",
-    "hash": "sha256-nXMFzWfor3E3aFiXOHtnD2q65i2r9EofWrtny6pk8qg="
+    "version": "2.5.1",
+    "hash": "sha256-fTUJLHC4ZZkxSt8Fv0pwYdoD/AjI5JPwKdpr1Npu82k="
   },
   {
     "pname": "Microsoft.Testing.Platform.MSBuild",
-    "version": "2.4.1",
-    "hash": "sha256-Z+WaryXPIey0Xm+9YXORz82RqzWuxPOLPDTQ5Qa7RhY="
+    "version": "2.5.1",
+    "hash": "sha256-M1E2gk5/m8i8d/ZwDd9TaiZPKyejB8MhQ737rBKpj2k="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.9.0",
-    "hash": "sha256-/RJOUlUCKDgC0qZ9ALc3nTm7nGa6hFktzxm3OQDscIo="
+    "version": "18.10.1",
+    "hash": "sha256-rtEsNPmOjjL1VCi6CRCLROMsbIia6sv6rGYciKUkbW8="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.9.0",
-    "hash": "sha256-RSJCqMGYoaT0XlSij6PEyjqAuSSbvN8sAv2bgYwC0e4="
+    "version": "18.10.1",
+    "hash": "sha256-1lLjkHDqSCMGjopGg0KwaNnztQrh/aP7V7E+ydtkgiw="
+  },
+  {
+    "pname": "Mono.Cecil",
+    "version": "0.11.6",
+    "hash": "sha256-0qI4MqqpSLqaAazEK1cm40xfmVlY8bMNRcDnxws6ctU="
   },
   {
     "pname": "MSTest",
-    "version": "4.4.1",
-    "hash": "sha256-pLeE5Vm7lb4jETagVSSaB3WD1J//FNnxtiwoqDwjLVo="
+    "version": "4.5.1",
+    "hash": "sha256-mSh4JiJL8GK67IvKKGh6tBfigXKqt+o6T0UTipFET9c="
   },
   {
     "pname": "MSTest.Analyzers",
-    "version": "4.4.1",
-    "hash": "sha256-LN/f7NpTUT18WNdmVtAtNU0quKDONK6NSGWHmHy5UM4="
+    "version": "4.5.1",
+    "hash": "sha256-cVEojeCv7lTed4nE8kbbiOc3KsB/eOemu/qcHUPX9iY="
   },
   {
     "pname": "MSTest.TestAdapter",
-    "version": "4.4.1",
-    "hash": "sha256-UPO2Vj1Egu1H2C2zx91FypvxN4PVY/NkD//tVf4UIeg="
+    "version": "4.5.1",
+    "hash": "sha256-6hTrGg/iiXUU+DvIm929NF4Y8voGnVp7Bbr2J1fO3Ak="
   },
   {
     "pname": "MSTest.TestFramework",
-    "version": "4.4.1",
-    "hash": "sha256-f5Ct5wA+q454Bq5KnHbhLiwWI+KHlAyBl7K69v4uonU="
+    "version": "4.5.1",
+    "hash": "sha256-tMPSCbG5nXljZ0OhBTz9Cjx6G7+eG537/91RdhADWiY="
   },
   {
     "pname": "Net.Codecrete.QrCodeGenerator",
@@ -526,128 +531,118 @@
   },
   {
     "pname": "NLog",
-    "version": "6.2.1",
-    "hash": "sha256-xKUn24ZEhMugwRTl8nbaPzjCBtElQXyZr7pBknwUkWc="
+    "version": "6.2.2",
+    "hash": "sha256-vYdy+wLPnBZFHUWphM0ysBYhwCNLAhkZI9+Ag9Y0Mm8="
   },
   {
     "pname": "NLog.Extensions.Logging",
-    "version": "6.2.1",
-    "hash": "sha256-/kcMzCQZa38Mk0KIre/GPUd0Xl4DxvKh16XwYE7zaB0="
+    "version": "6.2.2",
+    "hash": "sha256-AZMbA+Q6V6zaeOpi1Fie8jzry2Lb45dQ1tDnQFdgOIo="
   },
   {
     "pname": "NLog.Web.AspNetCore",
-    "version": "6.2.1",
-    "hash": "sha256-ieVYPZk9WA+bIrxW+HAc2Gg+RzJ4E7dpdSgkhAn5OIc="
+    "version": "6.2.2",
+    "hash": "sha256-dm4WT3xDrG26elp7odj5gYlng6tWxy0/YWgR86gISfs="
   },
   {
     "pname": "OpenTelemetry",
-    "version": "1.19.1",
-    "hash": "sha256-1Ee1vkohu7Z045hmDq4IJwg20c4T6r3cg76w8LKZNqs="
+    "version": "1.20.1",
+    "hash": "sha256-rSeox6iCM5xnXMHIm2i+58G/oAkuJqBZY+utl7PBSgQ="
   },
   {
     "pname": "OpenTelemetry.Api",
-    "version": "1.19.0",
-    "hash": "sha256-NE0rJwqMHqQ3RQf0G9DDdLvHqkT3gyUYvS2BrjP2tTA="
-  },
-  {
-    "pname": "OpenTelemetry.Api",
-    "version": "1.19.1",
-    "hash": "sha256-cUaAdCZTq+LDv6xnO2WDCcvvxPAbZWWcsKuw255Lsa4="
-  },
-  {
-    "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
-    "version": "1.19.0",
-    "hash": "sha256-wW+n2iBFjjZvgZd4MRElxreVnMzxwD4DnIhUHMY8chw="
+    "version": "1.20.1",
+    "hash": "sha256-C7UpZLEjwr3ZQxFckcqaK+AQJGTWlh8BQSFsjG/cou4="
   },
   {
     "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
-    "version": "1.19.1",
-    "hash": "sha256-JbBKtuGDIatnc+DPrwrdY8F7W3IA2Vv05ogmni6rOVA="
+    "version": "1.20.1",
+    "hash": "sha256-zNY3YsRojI5o7EWaTcVbJLBWTgkEslTpUN+ZKCcT+qU="
   },
   {
     "pname": "OpenTelemetry.Exporter.Prometheus.AspNetCore",
-    "version": "1.19.1-beta.1",
-    "hash": "sha256-1dHoc0iHMq19AH3zM1EuHtUtoyhKFbo4ZEPx2kusBoI="
+    "version": "1.20.1-beta.1",
+    "hash": "sha256-J4+OLuzUdzL3ltaAynF/BjpJjWOpQ7P6/cxTVi1S/kQ="
   },
   {
     "pname": "OpenTelemetry.Extensions.Hosting",
-    "version": "1.19.1",
-    "hash": "sha256-fmnye7co2DaF358fYlDDXBPdKnSQKrahi2r2U586clE="
+    "version": "1.20.1",
+    "hash": "sha256-y2VsIRMPNT2Cp7IRiQ3Xwp1BxIrFEgBuZu53uia5qhY="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.AspNetCore",
-    "version": "1.19.0",
-    "hash": "sha256-3/IbTylWFZJAfYWzJ331/O4kHBjoMlSCwxRUgb7HSqY="
+    "version": "1.20.1",
+    "hash": "sha256-d1W4yi38d8YqspFBc3LoxSME5IsQ/6aTu8GWERMNbng="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Http",
-    "version": "1.19.0",
-    "hash": "sha256-TXarDwQPggLOcnxfrJpEYOnHA1IP0SN6picXoWZu3OQ="
+    "version": "1.20.1",
+    "hash": "sha256-NRHdTtcZhRouITjPKOYC8z+HMl1luMPxlU0b1xxAGHg="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Runtime",
-    "version": "1.19.0",
-    "hash": "sha256-ZcZHXFA4OUk0UwqZKRXUNGxX14sK6PNytmQzm3UvUFw="
+    "version": "1.20.1",
+    "hash": "sha256-y+IalvakDtfyAaLc2L1x7ogwQubyz0dG7DjxmqsU0VY="
   },
   {
     "pname": "protobuf-net",
-    "version": "3.2.56",
-    "hash": "sha256-KjwRHyGwflQDjVaudT+NjRnfGhHb4CpCfn9hHVixI+E="
+    "version": "3.4.30",
+    "hash": "sha256-hxDFzxObqjar5RENSbkLsNFX2xTe3LN8tr7fSWzy1+c="
   },
   {
     "pname": "protobuf-net.Core",
-    "version": "3.2.56",
-    "hash": "sha256-NVvLreCvvvnS/s0syL5/L3mRpXeswP7E71C6WP9f2Dc="
+    "version": "3.4.30",
+    "hash": "sha256-/D/6S3rdbwBdisgo4f4PHNdlzP29bKoow/sPiEg9Jfk="
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.17.10",
-    "hash": "sha256-Bs+ozbh8R7jTcI0OcHtRyU46A4WzUY76PfgcvfdhtXY="
+    "version": "2.18.3",
+    "hash": "sha256-V7Ja2yX6rtV4kDG6XpQBc1OIebQBJAjQFL3d1bFfQDw="
   },
   {
     "pname": "SteamKit2",
-    "version": "3.4.0",
-    "hash": "sha256-zZC1rFB8Tro+40ObYril2rF9aH3FHfyBICtp9shkMVM="
+    "version": "3.5.0",
+    "hash": "sha256-aIJvc26TKZFCzQ449uTmC8kRSKb6ZemoNZqBlS3auH8="
   },
   {
     "pname": "System.Composition",
-    "version": "10.0.12",
-    "hash": "sha256-w2VkI0wSwCmdPBbzw+goaR8IHTPVggx/NYb0bwQQmoA="
+    "version": "10.0.14",
+    "hash": "sha256-N4JZwvz7m+unY2qemfddO58Xp0q9j0G/k3nl8JNio54="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "10.0.12",
-    "hash": "sha256-0LZCoza3j7REdbJyda1q6Yby8MNOmvqHRI4otNtp3aU="
+    "version": "10.0.14",
+    "hash": "sha256-LGZkKxNd8DturhR9Fq0I2hM4MrkWzGbRQ1e1IEIp3lA="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "10.0.12",
-    "hash": "sha256-cbCVNs7qu1olvhv+TgbKohMN1AWewpgjI1ZFwtZ97M8="
+    "version": "10.0.14",
+    "hash": "sha256-znzjQiWdeKBgWpYAWF1jNVTKBnVRADw6R1mb1cIUsSA="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "10.0.12",
-    "hash": "sha256-H8gvgMHb084dSxxwVwlMXH3xlnjxGbPuB6KPv5vrm7g="
+    "version": "10.0.14",
+    "hash": "sha256-5FRDWU6KbIuQPjBX3fq5/h9JI8bgl9jofGobj5VZfvI="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "10.0.12",
-    "hash": "sha256-gaf7471o4Q+EwuRXoXNUPYoL4LCHx1fKIdhJVfsTNwg="
+    "version": "10.0.14",
+    "hash": "sha256-KyHgijo/zOnI18OFk5AJv3uXMU0Uj9kCoTzYVuZeasA="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "10.0.12",
-    "hash": "sha256-bOTTP55EfAARjDEOTFaMiSuuyJmxe3LXvqI48N7DU0Y="
+    "version": "10.0.14",
+    "hash": "sha256-rlE75yeXq1/MeoujfGc1uri3VilrVXKy9r9a3z+lZj4="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.1",
-    "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
+    "version": "10.0.12",
+    "hash": "sha256-2RjeBEFopI4UinPoTG22+P6lcJY4SNxMA2MarZeVjdE="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.12",
-    "hash": "sha256-GnFB0U8lSpsQtbmW8mXKwTm+Zm7qEzY19TugOFvE1nQ="
+    "version": "10.0.14",
+    "hash": "sha256-atoYZG7zRdPkPiXqUpc9XLqYz5ED3xTfChj+toX6fzU="
   },
   {
     "pname": "Tmds.DBus.Protocol",
@@ -656,7 +651,7 @@
   },
   {
     "pname": "ZstdSharp.Port",
-    "version": "0.8.7",
-    "hash": "sha256-WsuDTZOv3TgiE8NV/TXbKRMHBsZKgWB8iDdKKr9OvAo="
+    "version": "0.8.8",
+    "hash": "sha256-9nlxkt7r9FNfBgHCJz51DaDAIGLjCj5KPEARuawiQDo="
   }
 ]
diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index 3bd453b6da21..e2035bca2a55 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -21,13 +21,13 @@ in
 buildDotnetModule rec {
   pname = "archisteamfarm";
   # nixpkgs-update: no auto update
-  version = "6.3.10.6";
+  version = "6.3.11.7";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
     repo = "ArchiSteamFarm";
     tag = version;
-    hash = "sha256-SUhrXSdL+STax1kTL/J1ZjYWs+imwNZ5MQiFoJJuXO8=";
+    hash = "sha256-ji/+urYyLLytYnk/eJefZW0Dnk+fvMKKXFOl23j/zyY=";
   };
 
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
diff --git a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
index 32e703fa0cab..08872fcf45c0 100644
--- a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
+++ b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage rec {
   pname = "asf-ui";
-  version = "2b36125533f41e624b2fdcdec44f37ad60c7daaa";
+  version = "66cde9c899248f2c2f2b4e8d402646a8642cb345";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
@@ -15,10 +15,10 @@ buildNpmPackage rec {
     # updated by the update script
     # this is always the commit that should be used with asf-ui from the latest asf version
     rev = version;
-    hash = "sha256-M+luCTH+kr9j5gDiWBy/rv/YAhp0MbqVFNpOZA7TRNU=";
+    hash = "sha256-rkfWL41Ib4ADfYYWQMsNSDYpHUwLTPdixDIdEWqvs0Q=";
   };
 
-  npmDepsHash = "sha256-C5C1imAN7nLKFfNTDZxOLQaUr4aGmCHIqZmB6IMPZYE=";
+  npmDepsHash = "sha256-y9lOp1TsMv9eewaMzP2SZOKGJsbazzoJWVbV/eS3P4c=";
 
   installPhase = ''
     runHook preInstall
