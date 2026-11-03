From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archisteamfarm: 6.3.9.6 -> 6.3.10.3
Date: Tue, 03 Nov 2026 01:54:47 +0000
Message-ID: <582511.patch.33594611c8ef@nixpkgs.nixlore.dev>
In-Reply-To: <582511@nixpkgs.nixlore.dev>
References: <582511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582511/commits/33594611c8efcf7c33c1f2e84713a56175ef62bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f501d287b65865736c36e0245280b0ec7081fb1)
---
 pkgs/by-name/ar/archisteamfarm/deps.json      | 201 +++++++++---------
 pkgs/by-name/ar/archisteamfarm/package.nix    |   4 +-
 .../ar/archisteamfarm/web-ui/default.nix      |   6 +-
 3 files changed, 108 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/deps.json b/pkgs/by-name/ar/archisteamfarm/deps.json
index f947f9e5750e..f231e4b4015c 100644
--- a/pkgs/by-name/ar/archisteamfarm/deps.json
+++ b/pkgs/by-name/ar/archisteamfarm/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.7.1",
-    "hash": "sha256-GH/AJ8aNoPixvsUIeTRvZH5T9rmQV+dk1QnpLBz/tGc="
+    "version": "1.8.2",
+    "hash": "sha256-sxS0JrUjD7nl0YHHgISh07iwZWFRhZhYXc6bwZYxT3c="
   },
   {
     "pname": "CryptSharpStandard",
@@ -281,8 +281,8 @@
   },
   {
     "pname": "Markdig.Signed",
-    "version": "1.3.2",
-    "hash": "sha256-jfZYxd91vssC/R89L92sEnswH7DTIpKb2fyckjAy1mE="
+    "version": "1.4.0",
+    "hash": "sha256-hyp/8Zu++XuyWPMTQF0M2477BxP1AB3nHOvRIO0xKeQ="
   },
   {
     "pname": "Microsoft.ApplicationInsights",
@@ -291,8 +291,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.11",
-    "hash": "sha256-RwBH8PntKXwmHFtitnqTTmry1C8hLT+vlDCAjSC0PxQ="
+    "version": "10.0.12",
+    "hash": "sha256-wgFQ5FKNBHSL2RH/mXaOLbLMdL2IryDyC9bKDXL3w+U="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -306,13 +306,13 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.4.0",
-    "hash": "sha256-px8qchiuY5rkujAZ1wGEjuuhZdZmsRSp+FCiTmRUA1A="
+    "version": "18.9.0",
+    "hash": "sha256-fubaxGJ8F22BnbJGfx9B7DVZcKPqHopri6eD6gcvwz0="
   },
   {
     "pname": "Microsoft.DiaSymReader",
-    "version": "2.2.9",
-    "hash": "sha256-ouOuoXyE0nz+ikwyz3C8C/CYkWa/sLlOXhkw65D+qCQ="
+    "version": "2.2.10",
+    "hash": "sha256-ddMkW7sG5FpEUSDbhw1R+d4SPb6P5UIsIoi5tdPzbP4="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -351,8 +351,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.8",
-    "hash": "sha256-YX986Og+47sJnNonmoZCqa54HCaZhJ8fJl45qeRaaUQ="
+    "version": "10.0.10",
+    "hash": "sha256-dbMT/THhkYtvENQvdRMnPrn7lKXxpPKjWQlG1HbvaS8="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -406,108 +406,103 @@
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.22.0",
-    "hash": "sha256-7bBFHdYh/nftSX7dodUj17SB0jb2hmumyYihn53kZAw="
+    "version": "8.23.0",
+    "hash": "sha256-zifppQ3IMcUZvypp0B7LLAShjGSf2jUReA3jRnTPC7s="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.22.0",
-    "hash": "sha256-8TW85/8cHUZaQrVb68YYzvF3m6l20acJ+JCOoAP0FRI="
+    "version": "8.23.0",
+    "hash": "sha256-R+IgPejqaH61agVBHOEP2eiieVbyrM7wTvKqLA24XZo="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.22.0",
-    "hash": "sha256-yUuLjrNf/kqVf1W2txx2GKc0tqM6IqOlcJkno8pVhP8="
+    "version": "8.23.0",
+    "hash": "sha256-9Ho55VVVAsXmWuUQXKuGh83Gz6mO4uQR86Gnjb+SVSo="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.22.0",
-    "hash": "sha256-cI3VoDGdlniZL4xsq03h599bDLu+8tlQE9PbbSzhq8k="
+    "version": "8.23.0",
+    "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.4.0",
-    "hash": "sha256-ak/emX4C4KQVzc0bSNK4bChS+dvb3FvxZbJNrmf/2+w="
+    "version": "18.9.0",
+    "hash": "sha256-PBkxJ1SimRYLr8sZIQTFdxmEnwVYmzrl/tLiHbz09bA="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.7.5",
-    "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
+    "version": "2.12.0",
+    "hash": "sha256-B42H4dhWZye4EID+Xr6X8jh5n0XcNwncX6iShkyiKic="
   },
   {
     "pname": "Microsoft.Testing.Extensions.CodeCoverage",
-    "version": "18.9.0",
-    "hash": "sha256-tNtPxYAoOlYmfPcdx5towgbmGRMxBDocUiAlAfXIgqA="
+    "version": "18.11.0",
+    "hash": "sha256-bZzK3uQ9rDhkMonxKyRJRipZqMhS3b8gbLnLA6IWeG4="
   },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "2.3.3",
-    "hash": "sha256-Doo1IAwnDlbqyg2Q6p82RuYYAQ7VkJnY4Pn9MDZqCOs="
+    "version": "2.4.1",
+    "hash": "sha256-WTwczmEqomSSPBiwqQbnfplwPIXiNf0q03Kr3+DPhbc="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport",
-    "version": "2.3.3",
-    "hash": "sha256-dN4W3c1v644WISanxnyg9JJ7upbYDzoSzBWAzipV+/U="
+    "version": "2.4.1",
+    "hash": "sha256-jJTmZLMfIYFtVWqJ/tOlwj9ZSbxozu4HGb2+WWtTdpQ="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "2.3.3",
-    "hash": "sha256-YAgHS3B0LwRvIHer285QuSrYCO5FcSpAXazL5pNHB4Y="
-  },
-  {
-    "pname": "Microsoft.Testing.Extensions.VSTestBridge",
-    "version": "2.3.3",
-    "hash": "sha256-/UlwUEIwQyNZxdD0jNcV34ZJ20aLe2kWQTvH3LOIHes="
+    "version": "2.4.1",
+    "hash": "sha256-mLii6ywdg2ASiOl7GwWrTwqSsDTC8ehsStnECwGkV2Y="
   },
   {
     "pname": "Microsoft.Testing.Platform",
-    "version": "2.3.0",
-    "hash": "sha256-9ZpWaMU5RmHXTJ3d/aM0WQ3u1IN0w2La4yrOqt7PB14="
+    "version": "2.4.0",
+    "hash": "sha256-Um9VdHBy6PrIbz7k6MXqnQjgc2F1X9Z3PbPu7VKqabQ="
   },
   {
     "pname": "Microsoft.Testing.Platform",
-    "version": "2.3.3",
-    "hash": "sha256-sH0AyrX0ny0JgVkgRLrvPXIKB55pQWAcd5AERYSzF0o="
+    "version": "2.4.1",
+    "hash": "sha256-nXMFzWfor3E3aFiXOHtnD2q65i2r9EofWrtny6pk8qg="
   },
   {
     "pname": "Microsoft.Testing.Platform.MSBuild",
-    "version": "2.3.3",
-    "hash": "sha256-JeU3+8OebODA2k6KSorm2P7piuQZRdS1hhJKAwdfSJA="
+    "version": "2.4.1",
+    "hash": "sha256-Z+WaryXPIey0Xm+9YXORz82RqzWuxPOLPDTQ5Qa7RhY="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.4.0",
-    "hash": "sha256-ERL2goDaM0vUElW25DM/5lI2WplE5E6g9mhTegY0bC8="
+    "version": "18.9.0",
+    "hash": "sha256-/RJOUlUCKDgC0qZ9ALc3nTm7nGa6hFktzxm3OQDscIo="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.4.0",
-    "hash": "sha256-S4T/6xHvov8jDcbcuZAOoutMAEudUb3dMP7MyxVa8Fo="
+    "version": "18.9.0",
+    "hash": "sha256-RSJCqMGYoaT0XlSij6PEyjqAuSSbvN8sAv2bgYwC0e4="
   },
   {
     "pname": "MSTest",
-    "version": "4.3.3",
-    "hash": "sha256-89T3FRTF7sQAfuAxYfOZhDrbLlzmT7vzPHhNZ+FORa4="
+    "version": "4.4.1",
+    "hash": "sha256-pLeE5Vm7lb4jETagVSSaB3WD1J//FNnxtiwoqDwjLVo="
   },
   {
     "pname": "MSTest.Analyzers",
-    "version": "4.3.3",
-    "hash": "sha256-eA2MisarWvwuAdV49WduYclUnC+hWfHaTt359U+CdCg="
+    "version": "4.4.1",
+    "hash": "sha256-LN/f7NpTUT18WNdmVtAtNU0quKDONK6NSGWHmHy5UM4="
   },
   {
     "pname": "MSTest.TestAdapter",
-    "version": "4.3.3",
-    "hash": "sha256-JwGx4QTT2v/qKcuGg1PCqA04OnrB4eDVSUSaO6G+TgA="
+    "version": "4.4.1",
+    "hash": "sha256-UPO2Vj1Egu1H2C2zx91FypvxN4PVY/NkD//tVf4UIeg="
   },
   {
     "pname": "MSTest.TestFramework",
-    "version": "4.3.3",
-    "hash": "sha256-d/KPWV68JuLlVKtwdXtfLG/tBJ/d4WY9DVY1fOBhpzQ="
+    "version": "4.4.1",
+    "hash": "sha256-f5Ct5wA+q454Bq5KnHbhLiwWI+KHlAyBl7K69v4uonU="
   },
   {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "pname": "Net.Codecrete.QrCodeGenerator",
+    "version": "3.2.1",
+    "hash": "sha256-Kjw+5QfhDs24gylIE5SC+a81UjmQNo9w1vNbEwRDWcw="
   },
   {
     "pname": "Nito.AsyncEx.Coordination",
@@ -531,58 +526,68 @@
   },
   {
     "pname": "NLog",
-    "version": "6.2.0",
-    "hash": "sha256-0xxH2xUXDGaWfeH+Dk1VeZfj65NSKtxTzw8Xau4NeUU="
+    "version": "6.2.1",
+    "hash": "sha256-xKUn24ZEhMugwRTl8nbaPzjCBtElQXyZr7pBknwUkWc="
   },
   {
     "pname": "NLog.Extensions.Logging",
-    "version": "6.2.0",
-    "hash": "sha256-uwTAGEtm1PKu6Que5FgXPsJPtd9JNn5YKzkEpgf1kqQ="
+    "version": "6.2.1",
+    "hash": "sha256-/kcMzCQZa38Mk0KIre/GPUd0Xl4DxvKh16XwYE7zaB0="
   },
   {
     "pname": "NLog.Web.AspNetCore",
-    "version": "6.2.0",
-    "hash": "sha256-3BmNMi9NT5j5EnHDKzBhFxh4JxcuXsLfPgEBcKCvEug="
+    "version": "6.2.1",
+    "hash": "sha256-ieVYPZk9WA+bIrxW+HAc2Gg+RzJ4E7dpdSgkhAn5OIc="
   },
   {
     "pname": "OpenTelemetry",
-    "version": "1.18.0",
-    "hash": "sha256-r1jytFUP2GnoeiYru8qZDDpvWIA7eVU5j2GM+/wOASs="
+    "version": "1.19.1",
+    "hash": "sha256-1Ee1vkohu7Z045hmDq4IJwg20c4T6r3cg76w8LKZNqs="
   },
   {
     "pname": "OpenTelemetry.Api",
-    "version": "1.18.0",
-    "hash": "sha256-k0duyYLYxWzHWzxzjXQ95Kr3eW+kpu5AQOmHNBTgusY="
+    "version": "1.19.0",
+    "hash": "sha256-NE0rJwqMHqQ3RQf0G9DDdLvHqkT3gyUYvS2BrjP2tTA="
+  },
+  {
+    "pname": "OpenTelemetry.Api",
+    "version": "1.19.1",
+    "hash": "sha256-cUaAdCZTq+LDv6xnO2WDCcvvxPAbZWWcsKuw255Lsa4="
+  },
+  {
+    "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
+    "version": "1.19.0",
+    "hash": "sha256-wW+n2iBFjjZvgZd4MRElxreVnMzxwD4DnIhUHMY8chw="
   },
   {
     "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
-    "version": "1.18.0",
-    "hash": "sha256-0nrZ5F/t/EBuFoIF4G31CMoLjjjtJ0XwiVp2a++Ptu0="
+    "version": "1.19.1",
+    "hash": "sha256-JbBKtuGDIatnc+DPrwrdY8F7W3IA2Vv05ogmni6rOVA="
   },
   {
     "pname": "OpenTelemetry.Exporter.Prometheus.AspNetCore",
-    "version": "1.18.0-beta.1",
-    "hash": "sha256-mmzUVBMG2KF4WYKKmfjZfjxrZv+KEd1jd7WAYX504Ok="
+    "version": "1.19.1-beta.1",
+    "hash": "sha256-1dHoc0iHMq19AH3zM1EuHtUtoyhKFbo4ZEPx2kusBoI="
   },
   {
     "pname": "OpenTelemetry.Extensions.Hosting",
-    "version": "1.18.0",
-    "hash": "sha256-uIhH1HtU3Ycgt6ruH4ObgRkyPzDFaU4PO1CH2GiNUrk="
+    "version": "1.19.1",
+    "hash": "sha256-fmnye7co2DaF358fYlDDXBPdKnSQKrahi2r2U586clE="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.AspNetCore",
-    "version": "1.18.0",
-    "hash": "sha256-OjvhLGwJHWCCnjLdONuL6QIcpvAzDlb7/34G56QS3hk="
+    "version": "1.19.0",
+    "hash": "sha256-3/IbTylWFZJAfYWzJ331/O4kHBjoMlSCwxRUgb7HSqY="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Http",
-    "version": "1.18.0",
-    "hash": "sha256-MCvYq4Fq5qMiObHq9s13mKXegi2MDxM4j0SNyWMbcgE="
+    "version": "1.19.0",
+    "hash": "sha256-TXarDwQPggLOcnxfrJpEYOnHA1IP0SN6picXoWZu3OQ="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Runtime",
-    "version": "1.18.0",
-    "hash": "sha256-SoQDQTgWBad8wpRESNXllkd7z6ZtPZblO260WWp7rqA="
+    "version": "1.19.0",
+    "hash": "sha256-ZcZHXFA4OUk0UwqZKRXUNGxX14sK6PNytmQzm3UvUFw="
   },
   {
     "pname": "protobuf-net",
@@ -596,8 +601,8 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.17.1",
-    "hash": "sha256-llpxBLdTyatjr1Ku+aJ58iwEgxHPEbaa9NHge4iptDU="
+    "version": "2.17.10",
+    "hash": "sha256-Bs+ozbh8R7jTcI0OcHtRyU46A4WzUY76PfgcvfdhtXY="
   },
   {
     "pname": "SteamKit2",
@@ -606,33 +611,33 @@
   },
   {
     "pname": "System.Composition",
-    "version": "10.0.11",
-    "hash": "sha256-Xy2eu9QYetykNyJaDAAIaarP/R/EZh38eG3FdYg49ZQ="
+    "version": "10.0.12",
+    "hash": "sha256-w2VkI0wSwCmdPBbzw+goaR8IHTPVggx/NYb0bwQQmoA="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "10.0.11",
-    "hash": "sha256-1p4YiiZL7pwhuBIu3kL4H5C078B/0xFtGPTVuH364WA="
+    "version": "10.0.12",
+    "hash": "sha256-0LZCoza3j7REdbJyda1q6Yby8MNOmvqHRI4otNtp3aU="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "10.0.11",
-    "hash": "sha256-P5yoYET5j85BOuGublA1CdTYlXTvWWlA5sk52+4goww="
+    "version": "10.0.12",
+    "hash": "sha256-cbCVNs7qu1olvhv+TgbKohMN1AWewpgjI1ZFwtZ97M8="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "10.0.11",
-    "hash": "sha256-PfiX7CD+T+9hRU3NRCEfUp9BGcFGQdlKDG1sYi/Bq74="
+    "version": "10.0.12",
+    "hash": "sha256-H8gvgMHb084dSxxwVwlMXH3xlnjxGbPuB6KPv5vrm7g="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "10.0.11",
-    "hash": "sha256-jEC2yTNydHEs/iSrygIJW9VSPVv9w0/q6XFUx/h/Gmk="
+    "version": "10.0.12",
+    "hash": "sha256-gaf7471o4Q+EwuRXoXNUPYoL4LCHx1fKIdhJVfsTNwg="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "10.0.11",
-    "hash": "sha256-k/WfK3X+BkKWTltHzPXY7GMYxIk2WuqYHAOlskOLxJc="
+    "version": "10.0.12",
+    "hash": "sha256-bOTTP55EfAARjDEOTFaMiSuuyJmxe3LXvqI48N7DU0Y="
   },
   {
     "pname": "System.IO.Hashing",
@@ -641,13 +646,13 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.11",
-    "hash": "sha256-YZi5wcj1Rfnt4SygMIWtdPNitbMwJeNEbtfpa0gPTtE="
+    "version": "10.0.12",
+    "hash": "sha256-GnFB0U8lSpsQtbmW8mXKwTm+Zm7qEzY19TugOFvE1nQ="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.95.0",
-    "hash": "sha256-QMJWrpYvjrbaPMH+5+1IQN+YSWG6wQ6jcESUx87ZX3I="
+    "version": "0.95.1",
+    "hash": "sha256-LUum1jB4RxzgfoqwxKoTRe7UdhTikbBh5Em7g4gvp3U="
   },
   {
     "pname": "ZstdSharp.Port",
diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index 8bc19a012760..3a0b8c0e64be 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -21,13 +21,13 @@ in
 buildDotnetModule rec {
   pname = "archisteamfarm";
   # nixpkgs-update: no auto update
-  version = "6.3.9.6";
+  version = "6.3.10.3";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
     repo = "ArchiSteamFarm";
     tag = version;
-    hash = "sha256-sbLctGmF7JTDkqQQK0FARksptFkH05oMuZN3L+P65Z0=";
+    hash = "sha256-NxbTEdcgxU/vFlbwOjqyzyImlij17tXS9at8JYkaznM=";
   };
 
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
diff --git a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
index e731f48d11a3..32e703fa0cab 100644
--- a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
+++ b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage rec {
   pname = "asf-ui";
-  version = "ac9d5e40ff8865fb9542eababa9a03a774782a1d";
+  version = "2b36125533f41e624b2fdcdec44f37ad60c7daaa";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
@@ -15,10 +15,10 @@ buildNpmPackage rec {
     # updated by the update script
     # this is always the commit that should be used with asf-ui from the latest asf version
     rev = version;
-    hash = "sha256-NsETAXfH2dqKjU/vmkpRU3NrRdxwOg/JbAshXS3R9Uw=";
+    hash = "sha256-M+luCTH+kr9j5gDiWBy/rv/YAhp0MbqVFNpOZA7TRNU=";
   };
 
-  npmDepsHash = "sha256-7z2/2BM8p6TsMNNaMKcS7gzKUvHMZk8P3OIPBg7raJI=";
+  npmDepsHash = "sha256-C5C1imAN7nLKFfNTDZxOLQaUr4aGmCHIqZmB6IMPZYE=";
 
   installPhase = ''
     runHook preInstall
