From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dotnet-sdk: 8.0.427 -> 8.0.428
Date: Thu, 19 Nov 2026 18:17:15 +0000
Message-ID: <590548.patch.ef650a76df76@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548/commits/ef650a76df768014e7c3ec12f9cb4dc138ca2cbf
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2be5306498be00de640533cee0113b8d218aca04)
---
 .../compilers/dotnet/8.0/bootstrap-sdk.nix    | 110 ++--
 .../compilers/dotnet/8.0/deps.json            |  36 +-
 .../compilers/dotnet/8.0/release-info.json    |   6 +-
 .../compilers/dotnet/8.0/release.json         |  12 +-
 .../compilers/dotnet/8.0/releases.nix         | 588 +++++++++---------
 5 files changed, 376 insertions(+), 376 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
index 9b7d81c37fd0..823a46f319a4 100644
--- a/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
@@ -5,14 +5,14 @@
   fetchNupkg,
 }:
 
-# v8.0 (maintenance)
+# v8.0 (eol)
 
 let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "8.0.31";
-      hash = "sha512-IJZNYlvt7fSK2NBdHV03ethT05+zls4Z3IpfdHCL6NqkZwSp2jwwHUzSmPFMOC//e5XKxoYDPlDNI49pPg6IvQ==";
+      version = "8.0.33";
+      hash = "sha512-vtHOb5B7NHm4HenhxTYi2TP18wvKCSYknMmS1fKTKW8xWPYkzc240HocCrSckaBFIjwkSj1bA5VsfPJF7emexQ==";
     })
   ];
 
@@ -20,29 +20,29 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-eZyl+7Lc6iAQMLugc3aoGCHIQHNPhp/z7Y3KjDBVxM2Xrn2oV6lOAcuIsqCZYMl3cLwvPQCTcZR6u0eprk2MZA==";
+        version = "8.0.33";
+        hash = "sha512-e2RWU9+/I6kaSxD0eJB59GxD9uhu87NXJhSHBUJtH9NxDM5YJHzcy8pMQyX34bOJYL1IxLPdvmzZTvBO4LLoyA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-sVXSUEY4xKRqemHAFL17RZvQvjASKX106kzYi5RUYi8Rc1Gu8LLwc/mfKLAJdmxbIzyek+kf0ERGeuVUNPaCUQ==";
+        version = "8.0.33";
+        hash = "sha512-oxxlKm277tLRewZxmdCxaxCEMNB/F83AG/bDPucvfuGjZCCEXbXYAagbpdUvdcIpXA8eiRTxVDUnGHbt501cVA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-iLmipFPaSmkTlFuuXzK9VxZ1R3aL77y1QIJ8h4fII02faWmO1keb6Zul7lFSRVAi9Zh2jFBiezYXQnrJbxWAnA==";
+        version = "8.0.33";
+        hash = "sha512-cFNes6IcxNFRLcNYM5Z4bPMpzvlEpp9t477Bn8cPI2QigCXVK0AgbuAMpsdLrbo8P/dG71q6l0ZVh4M02MXkAQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-fiKe3j7r7m8ByBtUt/vL0HfUwHsYGxnNXmDDW+DgC+UAItw8tKULBQ80fjxV8XC7rrJIBLrFzDCylkrK0GYYdw==";
+        version = "8.0.33";
+        hash = "sha512-KyuC0oi5UAcFOJV1eibi5gDarSXRrSTCgRjAerdvpm/j2gpN+4wUmjisWc7jsWtvzPdia8htiunfHv1dEcJ8RA==";
       })
     ];
   };
@@ -51,119 +51,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-7Gq7oIx+qc9M6Om1fGuJUPb1crlZ6YXx8dKYSG1Ly7WB3UbqV0CnyH7VA1s64Dx00QVHTsOIBWPnBhqub+6eGA==";
+        version = "8.0.33";
+        hash = "sha512-X0a/xbHzTrmjrkXkLWMB58jSVqpmzyzO5xslMWQ9WPxBMgKIR0Fhl2Ydd1mqBlgmtfPTUv47GFS3Y5Z5DCL+lg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-CECd0hR9BAtAvvLV7fluqpx/TvIu2rcY7LGx6OZ5/ns66n5Tbz5yDSTrKR+C15ExIpz9D/zg4TnZwOqauQm5NQ==";
+        version = "8.0.33";
+        hash = "sha512-sWbb6vpLVfSKgPiKzDGMLBVWh4T9iExHSktxwsRk/TvYHf9etdYQzsL//1k48pow3RPrP+poO1w73MY2WqYNHg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-dJzphqP88n9+LwzDYLKU5x3JdzgPIu47g4WV5eGTd/H6Zfc9mlb1/58azGjUrTX33+SLFtCzGm0fmd+KnliP1g==";
+        version = "8.0.33";
+        hash = "sha512-KnoyKzoQwuCBY9WNnj/Wsxn+7UlpLabt9/j7REZs0LnxZG5HsX8vqY1jZuEH4byZZhTA1cBLy01IgnFlTRDgrQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-x8+6KJjRkEDmhWeBzEA7wRLS0z4Bn4uvsTs8XZ6EcLWCbpHe2ezqc8yj28rLk3AbTaoAIaYeB356x6k9F3Si8g==";
+        version = "8.0.33";
+        hash = "sha512-2ctqCMiqxeGnlc4mbFNEzxp+w2svSaYKRIN3U3Vq/C1p6gahM7HGUw6NJBvSdG7ryTPWHUlArAe0PGW922xZug==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-ekZeYPRF4trWaZkh2RgJeu4UC1OcV+Y9qToL8vNi++dzuGKdM+QdkiKMt02AU9mmTtfKAKyDKJWQXyf7vHNSLA==";
+        version = "8.0.33";
+        hash = "sha512-l8UatlgZ3cJkRYZYmJwTBT7dQ/erf9cbFpry6XP7IXA9+wNmgGhzzNihlUqIxtd2DTSMJj5cyowtW0fwyG6r4Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-CgZTEIxVCMSSPkUaO2UGOPg+MOsFuMQKb4UGLLQ1tfOm8HTWUGAP5jLWMW6HfHaHbHnPJimH9b8q6fOHsVuLPw==";
+        version = "8.0.33";
+        hash = "sha512-f9wFtPsE/e9pSpuJh5h7/a4XGK1DqLJxcy9++yIy+qcOcnzl7N6l6oNPIGZmDFcYNK6yxvmLL1lSP6NFA5wv+A==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-T+uwK5AsaYQjQiE22L01GGDQFFxYlfDh1XQjBRRWH71D51ysCv66f2FB/wtQfNXFd4H0eH3x3AmXSiuXh2PVjw==";
+        version = "8.0.33";
+        hash = "sha512-CQi6LfZtySQ4dE3t0kTwfSbF9hUvtPmUKeSDZTe8mCGuaaFai/Xy6xfniDDvGWpw0gWOJ60dnNqCaPtNdr3TRw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-KhnLtIs0PHDbkxz4WZZCaU8oIqDazGCwMGerZ4vyAXCnGVlbClVRGVFiXWEaeirtn2Zzqb67azRaOcchkkxkfA==";
+        version = "8.0.33";
+        hash = "sha512-oM7mEHEMWoEy0nWMWYmziothHbVUM7xy67jZeezrKLpwEI9wwQd6PAorDETVkuvKfJyHBocdew1AQ1MWZm1IRg==";
       })
     ];
   };
 
 in
 rec {
-  release_8_0 = "8.0.31";
+  release_8_0 = "8.0.33";
 
   aspnetcore_8_0 = buildAspNetCore {
-    version = "8.0.31";
+    version = "8.0.33";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-arm64.tar.gz";
-        hash = "sha512-pocdAChg2MuSA2DJj2/bT6hHDTQTm4O5AK7VEsQSfn7SIdGdbh2Iuz9R8+U2nmgPXlF+XDUYmTWBKorXdPVcWg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-arm64.tar.gz";
+        hash = "sha512-050baS950ams36ITg4Ju6dH2BvJGk6T/5JWhCZa8vU8zfQklRNpI3lpU6ubl7kdb0SqzbgRRbpGl1kCSEqiSWw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-x64.tar.gz";
-        hash = "sha512-2HDJSNVGCZOYhnJeKdi5wjUnfp1jstd63vzzhWO2aTLEgPG5gPHxg+KyrBwJ/AZnMOoICt8RSO/dZUsVA+aewA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-x64.tar.gz";
+        hash = "sha512-CON8bNCe3eYBcPP2VTHxtohhD2kvneYhJeL3IXv/oqwTDJ1rSYAyZqwtSRapGid+CVwia4Po6lZdfeQBRCKqbQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-arm64.tar.gz";
-        hash = "sha512-hBUQPzGfSAW1tvRHsXiHuUc5fq79gggSBtvkxvXDbMM4psWUWjdzwpKA5yVhK77JNIT9AUszMNMqVWt+TLxL9w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-arm64.tar.gz";
+        hash = "sha512-VNe9dIfXdV4FuRVgSGZIiC+JzVfSvBb+wd0mkWICsBUoWh9M/TDyxH/xTRoTa4KupUt1djD6CMJUCM1S0sstbQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-x64.tar.gz";
-        hash = "sha512-ScS8Q+gJYPDDNMCJE9sPDXWR8wvemjsPw3bn5YYovFb7/U6Uc0Brm/5T2WcF9HPqwRLDqvLdha1NcJklBAuGuw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-x64.tar.gz";
+        hash = "sha512-g6KfQsKXWVkjyw50aR1l0HVKKD6U3GFquLkglCP1Wb40L8U5TnqFbVEmcMYcag2S94IDVZ4Efdh8S6eH5X1WIw==";
       };
     };
   };
 
   runtime_8_0 = buildNetRuntime {
-    version = "8.0.31";
+    version = "8.0.33";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-arm64.tar.gz";
-        hash = "sha512-3cZrZek3fn84Bbp4oOyb6FffuW34ZjSd8r+WMxKTPGY+XbmL2EQ3idz2RXyo+BVARFCUbvh1YhF9Mmw6RCNGbA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-arm64.tar.gz";
+        hash = "sha512-qbol6ucvmOJSM64gLW5PtmY7LI2iO82deXyJ6LHQH1HekPGZTccQGl/vVttAHAWvGExeJRqbzlcK3wRMTjrlqQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-x64.tar.gz";
-        hash = "sha512-8za97FjVS/UNdKGzjvqC9ykNl2vS7Zi4RevLrELPDYzvUEaE/AiNSwX5hze5lr8zAuUr2cIwBd6ufGB4CyZS+w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-x64.tar.gz";
+        hash = "sha512-sxQDnTN6jFxL5qb5lxKiYYy+teGrfKx6XBy/HJe9NV9dEWuZMqjPxgSseEn3RjiJbroFNIksZRgxGQiroptPew==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-arm64.tar.gz";
-        hash = "sha512-GWPSqzeY79wrMwNO9X1CUoSaBmojE85ipXTlVtGeXpga/hPJVF621ZQ3hJcj4cg1DxD4BovPpreigVoHJju4sw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-arm64.tar.gz";
+        hash = "sha512-C+N7ZOofSWUbuqPdCOiUdpGc65i9aznSiINDnBbB2cvMz1zwH2fJEwlenyMjXcYhElpVGm5za+Tr3b8GDrgnWA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-x64.tar.gz";
-        hash = "sha512-10x0M+4x3SpdZnLvr+6yotQ/qEsZsdQeQSrK3+BKTNQEbN3VHA4QJ98KI/pgZYh+ASOlxlQN4ecxdI0hynW9tg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-x64.tar.gz";
+        hash = "sha512-uhd8Z4/OdC+ZH8XphbfiafqiMeRNNWIr4TgAy4scdX/9uD5uEIF8s8SLZPunOjAcLUG5HOf2BE4fZ582oOo7Sw==";
       };
     };
   };
 
   sdk_8_0_1xx = buildNetSdk {
-    version = "8.0.131";
+    version = "8.0.133";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-arm64.tar.gz";
-        hash = "sha512-ROJjWPck6gsnuo1LflD7StssPTmNZherp46m4sD6p50cphk6lX1M2NInj9H4Me2ePfSuFozYf4bpP7ul1nvimg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-arm64.tar.gz";
+        hash = "sha512-R5zeAooOsBegoUI5AUdt9OnUPJEvA8EDi4lPpMdT2ybXhH18zrsDh/SupiU07/kp96CwVbDtPbCrznCskWJXRg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-x64.tar.gz";
-        hash = "sha512-phgtPxNsUkSF2iSBVrJjAS66cBeaCEkTG1MxVIdw/BSaQjR/eGX9vU+BBXso+mjCOVqw6VSfLIomgxD0iiME6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-x64.tar.gz";
+        hash = "sha512-Wio0w4jxf/s8Gt/sETQoxwFSdJwjwDB6tl0vF+61YSXw9KL/K7ZsmwRaHUJB6ieSbiI9aZC2zX6imzzt4gtqfA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-arm64.tar.gz";
-        hash = "sha512-SUYa1MhX6L3qIDW80kIsrVtxWZofA7zc+e303lQ0gugooY9fDPC8Kehq6JtfI2GPpV5QtLMyff4IdirXNfuc8g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-arm64.tar.gz";
+        hash = "sha512-IXGE/jtLZ80mToi3VgTx90OdVlSc4drXpY18TH1JEGrQ67gqCMIJRZwQg6eq/RADbjRO2nto6THnQLUyRXDMSA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-x64.tar.gz";
-        hash = "sha512-hwzCOeAu+ZZ0WIRToRnLPtsSlUVOTo4ftUuMMJpHkpcD7W0u/YNL1508ePtwKidQcWIObDhp0N72xtKtpfm4dg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-x64.tar.gz";
+        hash = "sha512-9b6PR0AZjDBLGZni3frlsFz0GBkIHTIvNgx0S0mK9j9qDhIdgwmIlbmQAPIxLmklsQFbL9ppVtJsQzQakJ6nEQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/8.0/deps.json b/pkgs/development/compilers/dotnet/8.0/deps.json
index 1b0d5d8bc193..e739509ec9c4 100644
--- a/pkgs/development/compilers/dotnet/8.0/deps.json
+++ b/pkgs/development/compilers/dotnet/8.0/deps.json
@@ -7,38 +7,38 @@
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "96c5b1e0b31a7827d0def5a57750bf365fb879e7f3dd97ca405ffab887698ff4",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.linux-arm64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "sha256": "b31ac10d7e6ea6bb001958a3dac15b16ecbbb88d6eeb41d50aeb5b4f37f09ff7",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/8.0.33-servicing.26522.19/runtime.linux-arm64.microsoft.netcore.ilasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "246536e888db94d7490250fccc0cc43a20a4d2f8eaa01177e39c3d5a98099418",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.linux-arm64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "sha256": "0dc03f71eb216c4e529dff81635aa8ed7b0bec6f5ed9423fa4c811fcc95157b7",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/8.0.33-servicing.26522.19/runtime.linux-arm64.microsoft.netcore.ildasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   },
   {
-    "hash": "sha256-yZYo/CwWgs7/i+03rAyManG5bqcTrGzLqcsSjDF7fC4=",
+    "hash": "sha256-+Yylf/FHD8pWDDpR3Phi07BqnTgOh91TYgYO172V1KE=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.linux-x64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/8.0.33-servicing.26522.19/runtime.linux-x64.microsoft.netcore.ilasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   },
   {
-    "hash": "sha256-8QhXNEvaw0YiwZ3DEODvtnl80DdJTmD3L74AWAmOZpM=",
+    "hash": "sha256-T9z/4gXxfD5+5I5JlrOQkQ+z9cm9bQYr0ARqCbBV0hg=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.linux-x64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/8.0.33-servicing.26522.19/runtime.linux-x64.microsoft.netcore.ildasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "ef213cc19cd0a0430a02cfdeb8499dd86c915de77a86d89b8304aa1f0d5308c4",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.osx-arm64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "sha256": "593515e4a07785723e5e2e7629f0a68e8635c74e89a671c7ab6287f643a89c5b",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/8.0.33-servicing.26522.19/runtime.osx-arm64.microsoft.netcore.ilasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "63ec9a094aba639dd6914c24b11af713a8d7113dd2804158e4e30bc524fc506a",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.osx-arm64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
-    "version": "8.0.31-servicing.26420.15"
+    "sha256": "08d446cb90a690a9219d0d12f83269b81b59c4259b73864ebd56094e6fee6a32",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/8.0.33-servicing.26522.19/runtime.osx-arm64.microsoft.netcore.ildasm.8.0.33-servicing.26522.19.nupkg",
+    "version": "8.0.33-servicing.26522.19"
   }
 ]
diff --git a/pkgs/development/compilers/dotnet/8.0/release-info.json b/pkgs/development/compilers/dotnet/8.0/release-info.json
index 8c61feeba94f..b940be5a3f48 100644
--- a/pkgs/development/compilers/dotnet/8.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/8.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-UchyfbwrOtAYHMMX+3qqjlM+xLk2sl3T/qJbHYk+3+Q=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.8.0.131-servicing.26422.1.centos.9-x64.tar.gz",
-  "artifactsHash": "sha256-450mVoMpI68R0Aor0yoQMmq4Sg39IDB6hJHYrz+ecgw="
+  "tarballHash": "sha256-MaVUvHsLseBpdIpOVar6K0Q5eRG83lOjBJYKxguhypo=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.8.0.133-servicing.26523.1.centos.9-x64.tar.gz",
+  "artifactsHash": "sha256-/2dQDd04F1eOoWnyTI28MH/uLrHUKKMDzttqejk39xk="
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/release.json b/pkgs/development/compilers/dotnet/8.0/release.json
index 4efaecc0df97..079fba6e4bdd 100644
--- a/pkgs/development/compilers/dotnet/8.0/release.json
+++ b/pkgs/development/compilers/dotnet/8.0/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "8.0.33",
+  "release": "8.0.34",
   "channel": "8.0",
-  "tag": "v8.0.133",
-  "sdkVersion": "8.0.133",
-  "runtimeVersion": "8.0.33",
-  "aspNetCoreVersion": "8.0.33",
+  "tag": "v8.0.134",
+  "sdkVersion": "8.0.134",
+  "runtimeVersion": "8.0.34",
+  "aspNetCoreVersion": "8.0.34",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "7d1bf90885cff22e7da72b27e9848e42fd3cb1ae"
+  "sourceVersion": "9a6c09c460b7db4d44d34cd143af4c6113bd9e35"
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/releases.nix b/pkgs/development/compilers/dotnet/8.0/releases.nix
index e54d86738c3b..5c8c045fc36e 100644
--- a/pkgs/development/compilers/dotnet/8.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/8.0/releases.nix
@@ -5,49 +5,49 @@
   fetchNupkg,
 }:
 
-# v8.0 (maintenance)
+# v8.0 (eol)
 
 let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "8.0.33";
-      hash = "sha512-l4Au1RN1mRlq9VZOyEVygQfuBgRwtlliXjQYapMlshSDSeJzfwmQbUG2JQpqJ+L02eTpwiwqGe9wygulIzRXHg==";
+      version = "8.0.34";
+      hash = "sha512-U8ra1o/i+Sfb3QF30/f5MKfc7UVymmkhUd67UDxdx2cqZdMrX4mKS7ongx3mbRQmlX1YNnyUaW9IOtje/YTumw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "8.0.33";
-      hash = "sha512-/NtEGPRoHOl0jUqcDKYg0tv85rMpSqerRe/FXcJVfHlA8a0Cu7+kr4BF//j1KzJFTv8TMH0zMi7KkalSp9cAZA==";
+      version = "8.0.34";
+      hash = "sha512-cJ3FuXFiVcWrGLe4rPKrj3+1XDOtT3s+nVsKCggZnBphxSee0qMjHSgzWkRIZJSYLdK6EHsaONLgpwz1SQa3bw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "8.0.33";
-      hash = "sha512-sT+TrpGAW5ohk1RNlNS+c7QI33CMS/paqBA++RpBvQhBe5RK4qCeYGVQwIvSjb/v/Rh4E8Qv3T8iyacXeomHGA==";
+      version = "8.0.34";
+      hash = "sha512-QLps42KPNzKF1BPqXDJmCsUlImQbvXOs4J9ZaKJPAOGaH3Js0MCalnq213Hu93+meiiIu1GnajfDJb9EYOkBZg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHost";
-      version = "8.0.33";
-      hash = "sha512-hLPAjBiAXP5XBMKoah5K6iGkGnHyQkXrRy/JoeX/+RrFKNM2BqvjY4MNUhXS7/KA7Z2b/clMrCnTahm2mZ2D2g==";
+      version = "8.0.34";
+      hash = "sha512-Ns8o1Q1LE2V6elJ2AdjXLb7ga6UDJb2ZJSJ5D7QagVRLSHb+15UpP2y6Pqdi0ECigu7CkP3x4Ckz4G3PRSgAQw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostPolicy";
-      version = "8.0.33";
-      hash = "sha512-h0YoXYVU+trTSGFGzPuMiVvbprboX867Ylr1OhcqjilxvuPcj+paJs1mAJEm5eFTGL/xgAoxHFPryx3dZJfmHg==";
+      version = "8.0.34";
+      hash = "sha512-muA/KqU0ABiMXlPKIqMfHmB6uev0tYVmIFEpxpaKMrW6brT9p+tlDS14i8289Mr9qHryR04Sw5c5EZp/UIDGSw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostResolver";
-      version = "8.0.33";
-      hash = "sha512-chIW3I7Iyi+GILDI3VAZEM8y6xNex6Nh2jDUrnX3dNYDI7wGbPlnaHS7VzobqXt91yJPstGsdW1V0l5gSci5+A==";
+      version = "8.0.34";
+      hash = "sha512-bJLaic8GOzeRDJOQsOW1HLX+qsqiFmgkUnE9kf1tiV0wfrgwwfCFjDld1S4SNxcjmDVAPeQUKIEh1jntHsUA2A==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "8.0.33";
-      hash = "sha512-p47khTsLIBcxuNYHfC32UQemdCNeaMgRrVhSKOD2AKyWVpft94TFgRuT/j3LI0HwIHnkxL8uIsQXeZPnOOt5ag==";
+      version = "8.0.34";
+      hash = "sha512-Trh5NBB5dwV5OjxIiv1AHUxLCsqP4S8UGJYlbZ3ApKV+F7Fn9JsEAeJCey8G2C+i4j6XutfKaeb8ZAEpHu+SXA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "8.0.33";
-      hash = "sha512-vtHOb5B7NHm4HenhxTYi2TP18wvKCSYknMmS1fKTKW8xWPYkzc240HocCrSckaBFIjwkSj1bA5VsfPJF7emexQ==";
+      version = "8.0.34";
+      hash = "sha512-lInHviNuYNBhtrdVSl2qhL/fkr7WebqOWy345KB/0T2KBA00FDKbLLrBjFVBnDmip+9iFx0QSwpE7QWU2LQreQ==";
     })
   ];
 
@@ -55,118 +55,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "8.0.33";
-        hash = "sha512-JEoqx0eGKFG1bV6txYtR4wJh5HJ3G8XcjunCltGUrEHRDCwnt9bkmPZZjRiiIx4C9gPMd3c653niCWH+nUK6Cg==";
+        version = "8.0.34";
+        hash = "sha512-5G5h7UxwOsJ9ttIUAzCmkrnOVVWXMNrwVwWeuHU++Bm4EKQnr/hEY80ARcOueVzCkXysKkdmjkUKb+aw7ZdPtg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "8.0.33";
-        hash = "sha512-e2RWU9+/I6kaSxD0eJB59GxD9uhu87NXJhSHBUJtH9NxDM5YJHzcy8pMQyX34bOJYL1IxLPdvmzZTvBO4LLoyA==";
+        version = "8.0.34";
+        hash = "sha512-JvZL2Y3uoMMzjUtTwqLG9TAgiORUMSR6gbAue/HgXyxQPLWDfKgsSqcj9TwNFdC8Fkh4RbbQToKCk/1RILDoVQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-bmW7CFs11Wk9SmKd3oPeLtBjF+0P214Sm3KdBxttUrBUx55dyjYzzMYWk5ECt530VBCtwWc/G2VSdkodGKfC0w==";
+        version = "8.0.34";
+        hash = "sha512-maeFASMIS6nCfISvlfqkeCPxARSzXdeix7FTOEoybQC5fkC2RwvXpe6YHzvFBhPTZ943qg1KyLyiaZYH3i+03g==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "8.0.33";
-        hash = "sha512-oxxlKm277tLRewZxmdCxaxCEMNB/F83AG/bDPucvfuGjZCCEXbXYAagbpdUvdcIpXA8eiRTxVDUnGHbt501cVA==";
+        version = "8.0.34";
+        hash = "sha512-8gObESMPIfwpmIMzQbd2NjXpiAAQAzkGMwhp8Nsie8i2rKz/X5vMxidMWsQc7zLUPXhO+s2ULSH+R+CT45cJiQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-w4uu16OI3sucx6F5nYRJMamz3U3WzFvuQeFC6Ahq5ky3l2R2YpnBfryPu9MxEwjl2Cmx2XnMYV4JX/RUxsUHXw==";
+        version = "8.0.34";
+        hash = "sha512-92NlgRRa1e+CFgwmZkKqxXq6frRgc1uDfrHmlkoZ6FgPQrxcU5duzmqrezXHiJ+Zj9dV2NcM6opcEygCGt36qQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "8.0.33";
-        hash = "sha512-IOuEOfqOZ6bs7sqJC+4XaBs/Ts1457k0oXheQPywClO9SOmciOF1GpAkSx0T+/5hjsmaaVIWNKmbJ9X390N0/A==";
+        version = "8.0.34";
+        hash = "sha512-QQNumpwNB2Ef02LBUtHyjRlX68ViHxcAtxIOKRIxzZb5vLunQQmsN+rgCHm9BvYRzuXpJemBqIA4klyUhl2Luw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "8.0.33";
-        hash = "sha512-PjMYpxnpQ1cHICxrxVFeJAPRwobxMYnz2uSbrpKMZKAxhuFOy2NB8B84unTpyLRnA4PZkhbFrlx5bRaynBrCZg==";
+        version = "8.0.34";
+        hash = "sha512-nwwRNvdXtznNAUswh09erWC+7maTedKrE9nakWtKRJ7k933snUBNHaqIShFxves60M3nBg6r19MwL+Ae+fxQpg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-ECPxV6TjjBJQIQYLvux2j9fuzL26O/Tvvu0rJU94Rb2mooc42SFpDEw3133h+ID6SF2C1jAwTV5MTBzYhlA+5Q==";
+        version = "8.0.34";
+        hash = "sha512-00R22Bj9OB9smFwiw9zVXt+si+p8wEPJaXy1YiblPteyGs8JKIKTEZCzxiEkmW/TR9ZdVVPjH8Z1KXjtubTOuQ==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "8.0.33";
-        hash = "sha512-dGKYYD8rJU5NAQOzR6AYQKoH9KyLStJ0qbzXbHuh515+OEzjXafFq3+n5a6g4wngCOxcG9sJZpnsIsr67Y585g==";
+        version = "8.0.34";
+        hash = "sha512-QEVZGeDu18qePA01LoRoKs8TL97i6hwyTbkqxR2fsvAc4lMrlahCTwU9CoCw3wfNN8e7mdXvOCks8dahB3Cc+g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-vAB7p5ZvGWtHjEl1s17xkxZa8+yGtXc+yiSiyVWHXLzF2lB7p55QKoZdYX4N2qDQSVeE9ziocI/8nGbVAFNaeA==";
+        version = "8.0.34";
+        hash = "sha512-hVLLXBtNb+rGelRpu+kmOQ8ztDVsBb2AB6Oi6932l/+o17vsHW/Uu9EbYFkJ8vZ9VQ/VOlD9L2Zy7K+NEr5Hkw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "8.0.33";
-        hash = "sha512-cFNes6IcxNFRLcNYM5Z4bPMpzvlEpp9t477Bn8cPI2QigCXVK0AgbuAMpsdLrbo8P/dG71q6l0ZVh4M02MXkAQ==";
+        version = "8.0.34";
+        hash = "sha512-DRWMNt6Dbf45F7Y7SYDTIFR+TfxybbeKWtIRACHR7BEByZ5pRaPCFLVQXmwqKJHcpczkqzTcR2zT7x8P6TKsYQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-MBjtyyjGezi5+51hKo2ceOl5Z1kCxc+3ltMD7almtrxdnSPvkBQ7edr92VUCljiet7SOTj39yNCYQAEj3OB2BA==";
+        version = "8.0.34";
+        hash = "sha512-R7Ns0+QMm2Q2dH+R05Y5RpV4LPtHApmX9FKLJNX7UiP49Tlu0LI75BQ7R0oN5hFE16Ntxg3+33CChLE1qDdVew==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "8.0.33";
-        hash = "sha512-KyuC0oi5UAcFOJV1eibi5gDarSXRrSTCgRjAerdvpm/j2gpN+4wUmjisWc7jsWtvzPdia8htiunfHv1dEcJ8RA==";
+        version = "8.0.34";
+        hash = "sha512-tmhJzEmAamuHMmiAMZL1VLbRbw97VFBhvVVOL3h3MLGUz+Kfhm5aNi7IlypktfGMyvxbL/C7953naZfTXWVGjw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-v1oFPhZp+64tDaCA2QPJ82gfb+rZRgKJ2Y9kzSTtqgCg+5pjdURIUEOugJ2cMHFCCbx6IcMbj/fj235iozN18w==";
+        version = "8.0.34";
+        hash = "sha512-aPlKnVitchQ2q0v4S8Euj/8kMjXgNlWxAMhWlsOkYu5uQNDW6DYdXPmeZpryCEfOMwXXltoruxpEXgLyASU4sw==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "8.0.33";
-        hash = "sha512-S2hs6cZR+iJw7li3S9fE4Au2RznFV6Z3YRFhx9+3DXMTQE5ilEX56Zq7VjGnzwZa6SASZBifxyIYwkb/OUwAZQ==";
+        version = "8.0.34";
+        hash = "sha512-pOU94ULrO33PoxLJWbxwOuNiTkSU1ofSEJOTE4ial3pEI1OivPPJjaj40/zIejDj7F7c4roDRcX8mWZxUMJ4dw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-4gL/mZ2Z0ryRhYs93I2ceRwx7fN9Q6rjLpDpBDDZ2GWCWFbmfA/CM2lOnnJK4w7hKJl052g2eLfaPC1oE5lFGg==";
+        version = "8.0.34";
+        hash = "sha512-mTQMuAoBqx/0QvjHszXF1yAXqHbATbTu3md/DLbDKNnSUHCX+PxnilF+RB+KQSrUoDXt0mTp114k5xV4UL6w5A==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "8.0.33";
-        hash = "sha512-eF8yZrV2orNaTWp6XCyKL0LHeDMOxtZio8D5pgrA5DCQX2U7CrqWKFkW/F+mLRQ3j+TgHuWhhEm88kAxe1FmtA==";
+        version = "8.0.34";
+        hash = "sha512-9q46VMZ+K1SpWtby1GMfsyrvSBCDSH5Jia90Owf0H8xFoDhaZTp/kolddoaCYytbySXvix9rBNjSCPRD4M4BlA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.33";
-        hash = "sha512-WVmAhjrBqhUsk9waZyvo4r7mwf/wqImbPhy+d3RnTp6hPlNQqFKI4D4HHATmWjkqcVzueIp9q9oMTvwcLvsqfw==";
+        version = "8.0.34";
+        hash = "sha512-Qwb6+mysT752bLjmwDoGXVe+AFSjF3hmpc9lIWNMVe9mlu3S6JAOYuAsNfH0ifDUZjZcodb26xKX0m9wwvq0wQ==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "8.0.33";
-        hash = "sha512-u0jlbL4dxtVkrZNIrrCurXVjsngapE5WNVIVGOn/8v+xVZt7vO2d/kvsJIHi2IJ7KnXOdtzzzLhQtwSpVqk9ag==";
+        version = "8.0.34";
+        hash = "sha512-KznJDpY/sZWxosvmD/v5sJH9keI3A6i33rhpX8pE5BJf41TpKUf2KJOUBePZ5ue0y8PjbgSFQh+5P6skV5Naaw==";
       })
     ];
   };
@@ -175,566 +175,566 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "8.0.33";
-        hash = "sha512-gFiXkHLiL1RC+99clQPlCkZd4MYUzDYukwEF7EoOQa1xTBdJ0qBYbhAHBGZRDOnsgkh30KU/72PhvwU5+kokew==";
+        version = "8.0.34";
+        hash = "sha512-tHwbFOC1mLcrdYnZF/1VXg2kMNp4xpM1UOxbUAl4lm6uDBl0mJHLVymtKuvs33XP2ofOv2Qlj0bGDWI9N+r1BA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "8.0.33";
-        hash = "sha512-HhAK989ylXV07m9gIjGbKEChHdtTteLBF7a5GQM8motqux33LEqgcluW4UWOk2CB3oOrc+2fVxkx4e0HvaIkkA==";
+        version = "8.0.34";
+        hash = "sha512-49nGq9gO9PHbuk43kB2B9FM6x8iLRYlKzte18wo5SCVmFcYSacsNfOEoQJ+iJuGqRoeTlZ27NMepZd6ckmZMJA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "8.0.33";
-        hash = "sha512-IZCELpChRxJdvl/UgCtBwPTONylahZbLqthjeYHjt7hOwWSKEbgNoU0sD1HrkfaGE4nB91FMgCsG+rdbenEt3w==";
+        version = "8.0.34";
+        hash = "sha512-X1HIZf01dUoXgfEkx6/RDLB/gX1Pm2BgVr3gAZvUzWbENPL58x8E3Cdl/y/vKKOkmaZLWuH/+86jwa1hnN/nJg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-8lhz45+l7PspkLA6EHhiRn9n7ytctKGyi7bkTV3MRMXgC7R//QhejlJ+AjcH++Yr2Vy7rmXR72uw7aTHRwcWqg==";
+        version = "8.0.34";
+        hash = "sha512-Sv54qraxMA+x6MVy3bj1AIIdG1uVhvpt3RDHuU0hAcF0biB+c8eRUymeS1Hqe0XRTQh37IhjMwVsntk3db2XuA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-XAAcLsKjbibmVor+dY1TcM0ft9u+hVZlKov9h1Oq1RDJmrNw1VU/5JnyIRoaGxpnw7AA+DWFx8LvtInZo+RlVQ==";
+        version = "8.0.34";
+        hash = "sha512-8R7+ADNsVuatHF3ryZcPYCuqn0t8a1NLD58P5oEfZBKdruHTUEAOrQbPz7vitmp5y6xBa7Ez3yG8IljtiV5Y6Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-HE2M0KQZtxCu78rAH7HEzGNUkWBXqmaVC3X2vmqnNZfB+CEFFKrX2NQtqIo/V/SyBGz+CktPe0TddnRUoYRNIQ==";
+        version = "8.0.34";
+        hash = "sha512-LtNxyQmIkGUEKRvVUzVYQ/SdbERHaaAZBjiswJvBiQKWMmTDLeaSJ9w/Qs9hgbYFh8LaKmwUuQd6KlNORMQXTg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-72MUQPYDjdfST3pLm4ETy8AoOS+PXK9nL7Gsu/iBTCh12J2yvp2jtvLPa7fgL/MctQb0GV2TE1oINvdrhRWeiw==";
+        version = "8.0.34";
+        hash = "sha512-xiVXKJRi8iUo03eYUlEijL5j1+3Qb8cySoDu1doElxlnqkXe5TI76j+T4+i+Q8ajRJ/aNO587VsHETqP3mRM6w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm";
-        version = "8.0.33";
-        hash = "sha512-wVn5smVohgiuridGObez3WwSicQQsqjobO/zwYAj2wZkQnlK4WXTrPlkZUbgTZleVCnnpDLAkwOFKGA7VBf6ZA==";
+        version = "8.0.34";
+        hash = "sha512-llPDl5wkLeMpmIf2YGaFiVY5WiqlxD/9bxn6bOmqLiZ8kd/QOKxs74fOIc9jIv17WiH0VeYCgffbmr8WA84lEw==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "8.0.33";
-        hash = "sha512-X0a/xbHzTrmjrkXkLWMB58jSVqpmzyzO5xslMWQ9WPxBMgKIR0Fhl2Ydd1mqBlgmtfPTUv47GFS3Y5Z5DCL+lg==";
+        version = "8.0.34";
+        hash = "sha512-A2103IOU1wTsQVQ8cpkjcanMGlyOh4bNGilwFjeULQUgPRLfcleJzpOsmTVy64wa6uWCzdEsWN2lJt+9n+J24w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "8.0.33";
-        hash = "sha512-PCwuxnYKU5LQInYonBrl4FWHxEqGwOSvgVBnJ/cWWQawgbvNIJRqCN3iU/P5HHPpaA8bGs2yNicFKe1RO1Hp9g==";
+        version = "8.0.34";
+        hash = "sha512-DtVYmb1Kj/hecIVDiaYiD6RgFwalgvTnUuoyAmhhsaL1cDgSC8K183VeJHKc1tbWeMvM2pP2Wymst7p4nJQNWw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "8.0.33";
-        hash = "sha512-sWbb6vpLVfSKgPiKzDGMLBVWh4T9iExHSktxwsRk/TvYHf9etdYQzsL//1k48pow3RPrP+poO1w73MY2WqYNHg==";
+        version = "8.0.34";
+        hash = "sha512-PkWoDH2d/hjy9tqrEMCHu0GSkBic2FiT5W7eE5E6DJwIIviwug48e+iZ2s+g2IDu774QxnO2QKJB8Ud7nbud2w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-vXCRV5t89syWjrPbh0IjGEIiXAerPcFyEjp5TU78UJqyN8b1bS9OSZULniflue4oYGJDqC4icQt89A5mRVwzkw==";
+        version = "8.0.34";
+        hash = "sha512-o8HAF5s3Ejqxf+g9LvLxG1Ke8rwpwpjXVUuk4wK4HO6AcSdxqKBOGJIK50NrptIkHm59DHhlr/kP7cfq+O7iiw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-If1IjrcUScipsgFSnQ4cD2jAFJ7kq88pLvkQyZBsM4q5JED3bHpOa7OmqHC1agXyWyLSLIfvnlYYTnzUkuAGeA==";
+        version = "8.0.34";
+        hash = "sha512-mMrzD4ft+UCafdEk425MU28081Pvuq2lTW6nPqkUd4E6I6OJX4weoo3G5yxptZcJdmti1hMzC8NYMqsVLgM3bg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-h5bRaOYIPLdxZURFConjrq/T8/l01lbp06IQgqqMeJAPnwffVNWMVU1nt3sd54hGQafsjO0nRpeWydZlwztpCw==";
+        version = "8.0.34";
+        hash = "sha512-JE7bwG+U/yXL1ik4ED6m+zhcDPsBx13f6PWIbPoe49msaInlH+FF3C6pBKsYG9mGEEYxXY3pcb1wp68I5RnmFQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-fkZRla8n/1VBuHkpZa0yWyTmZmbRJLyAkSCkmLbf1GwMyjfc11jJ3dmyv0bKxz/q93WO3BkMo/8h2NHVcfqZvQ==";
+        version = "8.0.34";
+        hash = "sha512-w7HUws9ZetzjdT7XalwZ0l+PAOvYvrdtvGAtbWjjahhvoXsfFNgI37+3uG/RYRujrg/XsMwFU23nKILn+loZ1g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm64";
-        version = "8.0.33";
-        hash = "sha512-jyTASDlWUWyleQOypAa18uE91ijz/N9gtvcF3Bi3D1Dy3dukSnAvNCWCX8p9ck/ZsAEAWB7JWLmQdAcmh71SeA==";
+        version = "8.0.34";
+        hash = "sha512-EOGbiGPKJGd/xaR5WdAG3VHQhiX61RGqbb1ZLwj7Dh9XSNJgwy1ZPTeDeMuDvgCcgTN9TbvwDYGn8bvTehz4fA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "8.0.33";
-        hash = "sha512-KnoyKzoQwuCBY9WNnj/Wsxn+7UlpLabt9/j7REZs0LnxZG5HsX8vqY1jZuEH4byZZhTA1cBLy01IgnFlTRDgrQ==";
+        version = "8.0.34";
+        hash = "sha512-XAJi0bPTUoDWbLQ7xhJoQo/t9DAz5TdxmJ5IEvjF22UnMORv095QZ+XWCxgaJz+FcnDmDKUjgvvLJIGmks0vdw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "8.0.33";
-        hash = "sha512-Lmfpn4KWKEoWz6dUXymtwcJqiT5VZ0dpCvGYgySjb17mPjVNfkbXavguOCVPb/+HYVBIHsB0skvzqzW9wvNt8g==";
+        version = "8.0.34";
+        hash = "sha512-5KWYsmss0Mof30sjjCiNrN8tKM61+aSU0Qt+nQZ9a6W4TKymTOohO82N8vPawMoKMhEWHe32ConIwhT2EO89+Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "8.0.33";
-        hash = "sha512-2ctqCMiqxeGnlc4mbFNEzxp+w2svSaYKRIN3U3Vq/C1p6gahM7HGUw6NJBvSdG7ryTPWHUlArAe0PGW922xZug==";
+        version = "8.0.34";
+        hash = "sha512-fqB1EMzydBPvd+1yklsxA/5o/2TXlOQnjFoy1HMjYTlXT42e/8ej05/O4vHKtULM6NZiM4mj0N7/KCDoFI3CEA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-9DR8OMPYv4doqgIbUQaTx5K9m8p4+QnxbQBHPtojW3GaSc6VQ58WfcXmGyJqTLzEm8uNaex6Dq42LIGxoSNi0Q==";
+        version = "8.0.34";
+        hash = "sha512-CwhTig8OKcV1idMIU8DWkp5LTIz5fyiYV4HAY4JTT4AEkgKxql30RwWFx9qDDPrhh53Ygzv2r8ueecho7/8OBQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-ROWi+yD2lT7GPuAYZeTJGmLVvzHsY6Th0LXn/MTkKLpIqygrd9RxBeDPxpkrEYFpSVzlaaDbjbIsnknPsgkSlg==";
+        version = "8.0.34";
+        hash = "sha512-sKwVeVGZaib5gq6sqVNa9QpDLtSK1dA65cJiaf+993JKPGkO2x7NFVWJzZjkQQzaI4hn30K80+GXD1JwY4fKLw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-k1MC91PK5wNJ7t/JpHvlz3o19K/pUrqHSoL+t5jLGnth7maUTnk6xjXPEYqYIjpOskTctIWV3gy6JqGFIKKefQ==";
+        version = "8.0.34";
+        hash = "sha512-RymLTqEbdepvn2v7eXB1GS3FD4dK4YOoDhlaNcOBMJjvvYdLCrMPMNvAEOPnojCW702Bkyd5pnJ/ZqguFoLVbw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-HqU8QGrxVhbawtnZqdHZK8W86Sqxggwbn5SYbSYhSYheqmInkyLvsYFvo8caNKQbBVluXTSA/eCQXALCwNmP5Q==";
+        version = "8.0.34";
+        hash = "sha512-ZErzL15ExnZP11RSIfMf9t2bTogmGmXxqu98AiqjK6GKcwHE1e8n/b1QtNwXiyiKEqagA/j+FPc+cyGLZeCUbQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-x64";
-        version = "8.0.33";
-        hash = "sha512-ikDXjSbRJMUjREOTGc/e97CcSxe0t4hQfvvWrg+OuEhrhZ68oDpXSThbdTzM7zgKji7CpJQ5tYkCIpw/+TBLwA==";
+        version = "8.0.34";
+        hash = "sha512-y9k+9mHjlCHYxpuYt1R5R0SHO8aB2ZSv8OK7Vx0rz300xFARBu4904RMrdknPOEBEtyancUdNSAuIRkSZEWAmQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "8.0.33";
-        hash = "sha512-PFFGjfmo7yF/fcLmNJzgTmSt9eEqEIcv5YOLsRu2PB/eJTYlFEIAX5uqBkPmrjwmiwEIgeY3Tdt+wS81eOfEaw==";
+        version = "8.0.34";
+        hash = "sha512-CxdiLm3JLFQmOwyP2xpPoLvf9V0Zk6OY9RUljhFBxXBwzQKhNq3FIq/1NzbiKpP7TB+Fw8ObTu8mIWKvfFj2qw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "8.0.33";
-        hash = "sha512-FhrnOdAcz1r1XuBk0gjbEbZP0CuZ/iSpPMFz6WZcA8k1F6Swyg1HF/YlocelW8YBgpEQcs5j8FltDOV34P0QcQ==";
+        version = "8.0.34";
+        hash = "sha512-8N7C5KpV+VWWSyTCezatkwZqCDmtgmbH+d8VgXF9W9lHXfGxOfaRydWzPdfHmB9tQN5MjKIXD6r+fw9mziISsQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "8.0.33";
-        hash = "sha512-8YgscvRfGJz4AL7eiR+T77Jmjoccw0ZBm94eyTsgWysin2cjISN8krLxjOoIO8R/gYeRtuHl9ctj1DCy/sRXtA==";
+        version = "8.0.34";
+        hash = "sha512-XS9AG7Jnk/7Gs8wfGRMFv6noJqlV+jA/YNvI+xxYltTBgsQ9wncgQxoLW8WkxZ1wKVEj3wtIzHFRn/MNby3DNA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-jf/WCKojVgd7tybZ4WPXjkDeIYvNRgTXEK2lz0fv+UT35/fay2sY0r/RAacMkEXDnKwAAZT70xS9Hqr1iUXMGg==";
+        version = "8.0.34";
+        hash = "sha512-tr2jj7mYtfvLBzUEPwuzdChwzYiBd+TF7PcfeGCWR5J4YjfR/OtYHMdDRC0h7rk9iilEYyS9C/f2CEPbLQNqLQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-sWBPhAqzoEfu8/GXFKLL5mMYyvqsPwtyfUgWe3mCv7eTtbfLk1rkJMdbyPi9/WgbM4hAoeGvfLfwkwQLEG6UJw==";
+        version = "8.0.34";
+        hash = "sha512-FLrgGfl4l+2+tYYFq2PzdOwPMDxlHGs+I8sMyNpEqT7F5gf/5szJP9qt9o9THwzliiPSJECLuku+tlK5+GkhwQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-TZbfUkQrFh3Tt2LuSODiC8iYk53NQ6dRgJK0ygprDv/Ug6nC0o2ELAazpbAUn6w58dXPXJbg2TL3A0737a6BGA==";
+        version = "8.0.34";
+        hash = "sha512-RW6OvZbeakfG22e9qwj0dd6tTRevP9JT1M1VpBrdDDSNfzDShe+lDoRvBljC3uGYWN0o+qiLzPz/CWb2/PlCRg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-+VzUk1ri66YtzXHa24x3mZLb7LYf8J4cXVH5GXFhYCRr9FSpmg6gZ5vWf06ZSoOGoO0kGxuq9Jj+bc8nyFsy0g==";
+        version = "8.0.34";
+        hash = "sha512-tEEctzEaWn0d3Xiy7Z2C9tYMAScRKBc54TTreutzfsF6WGVi59iPDrD4m8zXf54ZBliI3fOVNwTle36MXzvKKA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.33";
-        hash = "sha512-Ch8fwTklgR97H1mmbPYWiWV+is8hNJ6iMTK1pWn0CH2x7md8rh1qy6udkE+R7xcJ7BVPaYkuml6OJ0TV/n8Zmg==";
+        version = "8.0.34";
+        hash = "sha512-aZPQNUUQRtdlGaVVY4g0kkVVjp8m8pXevpH0AkFb6K2lrsVxs3aJ73wJemom+4ZeYa0xBtVPjCHST39x5ctVsg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "8.0.33";
-        hash = "sha512-kx8AD5O2Dipxrl6zF8lxgTw5imxRd0Arslkjt9UCDOlNdBI8YTkL3dignN+C/rDdHEKn0LGke4biodFQuzVb/w==";
+        version = "8.0.34";
+        hash = "sha512-ScBLfs1aW8digmP/3y7dVGdht1E92okmexSq/FiGaGZOeO/PpvDENGKdlHhetUob2tm702UI7o7fyMfABps7Tw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.33";
-        hash = "sha512-hd/agqVigShnrgQqV/lmUD4ccjzuwuK0bnW1eyRMUhHRK+tDXeqTXtg88aC+ns9qneHU0iXOPEXGiiJquCLbNg==";
+        version = "8.0.34";
+        hash = "sha512-9IrE1slDqcgdbX1i9L/thWuQP+yMuoF4EAOKDW4QVICW0AKPkBWAygmFM/T409V2jmFH5mJd3GsEYauVgfFxSA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-E5jRSHk6a1hBDeW1hfqHBXc6Dxrwwq45V+Cvs3+kaJGj/r7F4PL6fqQXuSsxYJVdgFS+TDGDg8GYljcyVp8kig==";
+        version = "8.0.34";
+        hash = "sha512-Eu0zJWR/dd+/uu508+mI0bNkjoMx//Hh22WF9anWrUposxmIUtTHQ2MQ1mS7Kwv+Qp4UMZ2CYcIrN5StbEk1oA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-BDsEGHxLxaw7nDq8fNyauukOEZ9tPTcc3SoMpYgI33DlYP3ocGnMBqXO6pl2KGWYaaIAgPqOwNZ5nrB0JzTm6w==";
+        version = "8.0.34";
+        hash = "sha512-Dnkl3JZQFNWxVz0uDZyhF5HxDoFDwOgIocybZq/rEZLna8z6JIh0EeFGMmQBkobrVZvh8xYWKAEVjUMcspJ20Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-F2quvit2b71xKS/8tc7hGZLyPecyb9aq+yyy4kfN55KreuUJKb+JqypbbK2W6IC8h4VOq3a6RlRaBvpqLumLOQ==";
+        version = "8.0.34";
+        hash = "sha512-k2fbsjagn0g/WIKGWoSFf32Hln54bN4XLNjgaknAgBbt6Z24siiJ6hJ0e9pY5QpqAcJ0VYNNNQB3K3kJs6NWUg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-+22YBXMHz2HhpIhOmEi8A19NVmc9gGahUZqRF5I9WCsbvSAuyPHtQXmuCsfHDgv5wcxQ5N62UWvFG2D5apCI/w==";
+        version = "8.0.34";
+        hash = "sha512-9uIMq+YUuNq1TPyYLJ+D+yYvniJQrHDqFJiiN4shgsD3bYFkfQUdo2ryFyC7Auxjot9orMxIbyTpsfXUUuNpqA==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "8.0.33";
-        hash = "sha512-TOgXs5YzBo0QTHA6dR3i7qV5YZPxB0DJ7TkZD0bFreNeb7JFPOtW3TtPkn5V+XbNlg5wg7vcufGbQAEsLgubiA==";
+        version = "8.0.34";
+        hash = "sha512-yxKEO9mCGpOGPF8GIuiSooWG9v+KgOo+s9mytdtLyP4qVyjnPY6wnh9B+q5Wx2JN5q7j3is/dmAU9GlUIk/dDg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "8.0.33";
-        hash = "sha512-Ni9nBRpG1rZ9fKUUIfV4ep88EW4GhHrJqRqV9QLfAo89czduIFdtPVO7gy8ocx7qDr9kFLylZ4SwpDZq7lf5jA==";
+        version = "8.0.34";
+        hash = "sha512-17nVFB2mr3JrrvvHLnoktGFIqNPfCvV4Xor/LYQdA142FxnR/gDibxygzfHJBj5wVqjvXxTfpmxMAPVL+TJwNQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "8.0.33";
-        hash = "sha512-PtZ1+nJlVokdwSq8wuEKFZKlla0mmqIO69/Skq75BoK8NhkdYwmTKvVl05bK5+Zyar2MRXd3jYwpIQp12Y0plg==";
+        version = "8.0.34";
+        hash = "sha512-3HrDYVOSc/P/4gdFs3AWOMPCHzW7k145Nc8Pif+GszsSbkU7/ZGr1N4YeZ/Raex/NVvU+WZDE8IEGsG4wtTTJQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-kUcAyShnaVimsIyii1uaAfzL06oqKa6/KJddP7msEtoGLRbh8CP+UA2uTxpLV0aKwANkkNh8y1Ziu6gIlAeg7Q==";
+        version = "8.0.34";
+        hash = "sha512-HayD14+zSYlDWx0U/0fLzVRrMLkxtom4KmiBdW4n2iZyYcVUyormkZvkLSiFuUgcfOvCcuujdNQ3PMoD/Lm5pA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-0QrUFccioBAynJoVdEdv6z+E93ZgzBHe/b405PaVfpiQN5w898T2Y84c82cz8qWa7D6JfZKxYiTE0evLGY90cA==";
+        version = "8.0.34";
+        hash = "sha512-gtbzICd6WP1dwnx9iIpqoK/jAQAFsFtuj5KDqW/CL14u9sR3R/JmQ15mOubCCMFvIbDDPaoYs/mLntQMvi53tA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-UjdteVj3uSfgmAwojHbbjg3f7w9aQ2droqrRpt87P5mcgb3XRb7hFvz3i4AW8VwxBFfvQD+0a1MCUyfGBl+rwA==";
+        version = "8.0.34";
+        hash = "sha512-JTwfpjeAtwGcpXg2os/LX0AUowsSah4qoFPCCyScwlulT5iFLRzwJWxJON3XKr8n0/YMTzUCcRj5ryV5c/afWg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-kFaqd3v4Qs9H7TAIkfM3xYhsVCOkr308tKyHwvBZoQzeP0SzmJizvCisgZq/6RLA15sdDE5HBM1KwArdLSfXlw==";
+        version = "8.0.34";
+        hash = "sha512-8/HwgTlPsKQu+L71T1L41lQNIDT4nfSiz94hcdt3Y3VU6i1AV2KVpTmBsmqpBZ+QmOgaE8SY8p4UMFUNW0HvFA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-musl-x64";
-        version = "8.0.33";
-        hash = "sha512-75LcUYmFSyIn9NFIx+dbGFlBy9Xj6tIANPaFR5owXqtG7wuvHQihH3twRwR3QyEzyBTGJHaLIRP7doL96AVUYQ==";
+        version = "8.0.34";
+        hash = "sha512-rQ0WRS/KgdbTk0/o8zly/IGZCSXkEWVuvMXH1VCMLn2ounU5PfNGD+uwIpoTUTkjZPs7IZ8J21KNYSNWLjfYRQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "8.0.33";
-        hash = "sha512-l8UatlgZ3cJkRYZYmJwTBT7dQ/erf9cbFpry6XP7IXA9+wNmgGhzzNihlUqIxtd2DTSMJj5cyowtW0fwyG6r4Q==";
+        version = "8.0.34";
+        hash = "sha512-rxCNI2XL+CoOUcgkZtM1Jpsw3Vn5/k+p69dK7vvHFUdgGddNyOdBwb5mJzXT8d88Pk4tO/lr0+fAP7SrZk3xNg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "8.0.33";
-        hash = "sha512-8/8jqecDMCHdpxQwL+ibuKXLvqJxhXXH1dez8w5ggnRE7BwyCa8da9nAA3srOs4XnmH2AO2pWhrWfZfyE2V2cQ==";
+        version = "8.0.34";
+        hash = "sha512-FPf5y0ncSURlTDO4W2HZub669PsAedyVgZHhQnTgaQXtxUJUmZjs8/wmYoCy8TLSWA47AZ7WuxDNPpQKxLZnXg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "8.0.33";
-        hash = "sha512-f9wFtPsE/e9pSpuJh5h7/a4XGK1DqLJxcy9++yIy+qcOcnzl7N6l6oNPIGZmDFcYNK6yxvmLL1lSP6NFA5wv+A==";
+        version = "8.0.34";
+        hash = "sha512-sIkwzozTM7sgX0uiDAubEOV2uKhe6Svf37krfofbzOvmcuMmWWO/Sc5exX6oBNV+mmtrQ3N+E08stqPRKLPd6w==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-qsXHaUalvn2bjcoIm/ezNJIDurX6qXvRblEdgaM7JRlLXiU1Tz21Aon3VftotZgfHfWcnO4SmCuJpqYoDMqLhw==";
+        version = "8.0.34";
+        hash = "sha512-1GMoK2WyyMN2gIfHFBXVSHEEJSNw2fBcWFl+gu01Uk8xWGmSFSjDvv6iXiCIAu1/0iq+5QCcL9pqf++F3/gz8g==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-KdlyOBmTfXo4L8/VkYl82I1CYwrxd1mGFaEmnMHEN1/ycmsA1yQtgJZegipEZIin/32ejuJrg1JdztGWZEr9yA==";
+        version = "8.0.34";
+        hash = "sha512-F5CSGFGop/jY9DjW8oYqsgUSGa34ilatTgLl2ceOpdy81kXCzxasKOd2WIxhNm7D2tBWVc9IhDnFN5k2agxv1A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-BAc/Uj4W0RrdOR4lzQi9NcbKGnTMlpHfUzEw3HPTV8cO7EKlnCk1A96f6/OxMybilWY/CCpIhhNNZMyk9u5mDQ==";
+        version = "8.0.34";
+        hash = "sha512-UToPlYO7pSwPYRZ0kemExZziA4aXtrwvaUuhusj52OEK0DGeiCTMsHTxg9yfGyKUTyShXwlzy679j6bhtOl/zw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-Mkc4twkBhZEGPUMsTaGzbw36gnbA2iWLoqTQy0vtUH7v3DuKaPbyrbgoJhhgRmQGd93yKaUDBav+gO0L3DkOGA==";
+        version = "8.0.34";
+        hash = "sha512-g0058mE5Ib9nrPOyTd3X6HqnONwgJ1xW8tKTA0kaypOS6g0I7sgETbMr4/e8JEdZ/dTiltyyUTtaEH95ob/clA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-arm64";
-        version = "8.0.33";
-        hash = "sha512-YjGI4+E5mOyNzuBTyohGEoRHnaCT1qKLuGEpgM7XFa5167ggolrhph0UIjj90YJHx7Kpy4c01hnofZQQNxqK/w==";
+        version = "8.0.34";
+        hash = "sha512-/EdEkFh8UPrv70Q5SEIUvEpMMX7wtAhXO2jNb1cDyue6cmKxVinvg8yA/gqU7Dcqay95RqidhZdMjy5skTgu/A==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "8.0.33";
-        hash = "sha512-CQi6LfZtySQ4dE3t0kTwfSbF9hUvtPmUKeSDZTe8mCGuaaFai/Xy6xfniDDvGWpw0gWOJ60dnNqCaPtNdr3TRw==";
+        version = "8.0.34";
+        hash = "sha512-CPzJXxVPR86BFvK+WbfcJA/ldygRAZNhx/DuWnwx3ziy1s7HIqihpEKkYL5ilUQZYH7FqzapvLnfkP5oEn+BeA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "8.0.33";
-        hash = "sha512-vsQu/xBJdmrel3uJ+v0/CjR4C278BtTtcoy/oZ4SSRVcUpmw0rLiYrJxcZO2mLKJX1JM6nf9e4UZFNTRuFTNAg==";
+        version = "8.0.34";
+        hash = "sha512-R5DjILTLRVjc3IkUYtCIu9pYLFLbIxqesjDNSD8s0gWFQbth2dRRV1uqVigcrImzspp5wLNuXc2gBm9iK/Z7dw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "8.0.33";
-        hash = "sha512-oM7mEHEMWoEy0nWMWYmziothHbVUM7xy67jZeezrKLpwEI9wwQd6PAorDETVkuvKfJyHBocdew1AQ1MWZm1IRg==";
+        version = "8.0.34";
+        hash = "sha512-Ix0hP3yVFnNmnKrJ/HvSlQs5bR4QDK79NFrjylSmknXCbKoe39xUJ78Hdg7ya7koJqeRbiBgz5brc+IowQpCAg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-Kzu6hr9KnDGhkH3nWDYioyL5pBMHAIVo6V5EcgbFvwXoyrNajnKLbfJBKAIEXapEs32q/33ESh3diBlQ4yPN/w==";
+        version = "8.0.34";
+        hash = "sha512-6sfp64+xpbCEm731hoY2TSb/CClVARkcwviSHBirJQx9Q/MUPEmdug9V8t6XLjLwR32WmakShvZg+HW0ADuLHg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-guK7bbCZ2FISrBXtary2f7sYuyoEUvovUCAHC729Z6HPzzSVrylRETKPyvxkgMV7o+M0QbsACZAsQeMvfidmCw==";
+        version = "8.0.34";
+        hash = "sha512-RMrLWiwVq3GyDljeKoIV0sYQT8/mAuYQMoSUWFa95UZVWwmOdgDra06rj2aXnnYF24x2ZSssfQl2fAGyLRN1pQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-TUoO/88EqwNnvv0dKHsMSFxA9QJ9KbzlX2s2AE8IRhorxPMJV9ptZ6n5aKj+osJJ/EeOnIUC0l+bNtpbPoT6Zg==";
+        version = "8.0.34";
+        hash = "sha512-cgJSTZUu12FwxNd+mTBqcPSw98s0ycT0Qr31B2jAHCEqZRNoVwlxPYN2LZ140yrE4aeUsjK/U+eZsbCOs2R0Fw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-ChsP/ietgybZIdynxLErbMmXrEFoGEivmtRjo470/7YDXv9pmFk1YQv8ZY6+nqJ5OZoAwTo1oN3iyU4d7h4NcA==";
+        version = "8.0.34";
+        hash = "sha512-9XBpSGRapcpFzLP0dyfUpwj3gm6aBphtW0wRPs9BcxM+QYGu7kruMfb5vL2qw4kEwR4yt9OJPOdCg+FaKlCyrA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-x64";
-        version = "8.0.33";
-        hash = "sha512-P5D6vbj/covJHTWSgDdnMAtQO50S3+amxmo7DTTHnPqh5/bg/3Wk+9uYhfJtF8L/B1gaNdJYuMpHr8/OewaqCQ==";
+        version = "8.0.34";
+        hash = "sha512-4bByY3CEsTVMDV4exElqzpmsqE2CySE6srr339LM10ytdurBwlb6ML2NilDBzAvns+IWvjX4USlRynUpBivdAA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "8.0.33";
-        hash = "sha512-liKdcvHBwYbyZkYoVC+QYouEXLJLGf7RVfn2A41ueS0zEjzBDZwZfE7yWOYgQd53NDpyFyMeILexNyYrscsG3Q==";
+        version = "8.0.34";
+        hash = "sha512-Bjkn0ZQAwFisBtoBaqCpbnZFIJtLtq5lvPKFVnhfxGkTSofBFAw3Terc8t+DcO2cf72w3EBhIz//JZk5j1yPNw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "8.0.33";
-        hash = "sha512-ALIQQN1oeZQWU9+SHk5Yc9zjcA9KTUTA6OyWMimEim2RWTsoxUk+YFqjbOCUHMHt7I3BXW/g+glsgqWS168JgQ==";
+        version = "8.0.34";
+        hash = "sha512-9Sx971IXZUAp6a906c810WClq1O/cTZXejMkIYbix2EjJ6NguDieY2c4ejNwfzw32Cmzo0mfxoQ0lznUOkEmsw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "8.0.33";
-        hash = "sha512-FMVxwioECbe2SHp5DN85EL5HC9e76IRDgKju1IiTw53Of7xGZ3eK8MyHm8qPhICQgbRh+JqPsCPGbaj5Ne9OxQ==";
+        version = "8.0.34";
+        hash = "sha512-cscv8gHjz2CKjXdvTLOx3Q8CiqCeDhw6Pidm93bBLN/f45KwABZPP7tcMmFXLl2ZFoP5Ky4lwtqvd+1Iwlhi2g==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-s4a1ky+NnNCEO1v8MBkMhgNwA8B4cY9bbq8lik+q4waQgHJ++0L55IbA7mSfWETdQVBrHgRkKOnDUpRxGMAigQ==";
+        version = "8.0.34";
+        hash = "sha512-CKQPoyzqioPSc2or8/wn7FFmoqNNmLDwaW/EUsptgYLxotF4sqMmUfJne0XvwODuCQjZLeMdrZrb82ne5C2aXg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-6Nef1OEW1Lw1n+s2rJs28QcFDhehB86vIvEnGuCaWW8aY1pRUVZHxNlNS4jTurVxvmGGcAzX2utgJ+F3bHE9OA==";
+        version = "8.0.34";
+        hash = "sha512-H58QEaH79LlCAN680k+epeazRPdsGff3azwHH7lsEWQpdelQ9ksemluim8fb+JvsUkma27UgrAOIonffXrSTDg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-Oys5oTuuL9jdbL1ijzaOFwjoEOjIoUxOUBoy7df9EURutdjfjH4L0325HN8dyfzh9YxE/9SerDQeSLv2+gaQaA==";
+        version = "8.0.34";
+        hash = "sha512-lsApNQyLt994SmEcKPdOj0jBmQtAa2vyuzn2FkraHEc+6XGXaT3MltkemgSQ9QrQlAf9U6mfXg24RmCm4ZI37w==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-qx3JWKzkKTg7M12V7wZ33XFBC4WNEFD83UQlaWRLvjzR93JFtTGXMm4DG3fLKka8Oo5SsVZ22VQLYMjNIyE9lQ==";
+        version = "8.0.34";
+        hash = "sha512-6bHNuNLL5KPdfMmyGmi8OjqwkV9BO8vPI0OkCw3cBq5gtwh1Q4Y1YHnDWQKW0xDBcft1mcIR+Vk+pTQ8nQvEMw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "8.0.33";
-        hash = "sha512-I6kPPL9caRk0HmE7T46DX/kOsUKD9IehbI4v1EPtH+0H6Al9Rjld68Qz85fXlGUcQlGoOIl/MkmIxsd4FjGUBg==";
+        version = "8.0.34";
+        hash = "sha512-ET5RAxfgTuXDnRzCtqQ/0j7wKoz8BF1V82mNlWI8rSTNE5wAWUvCZXuASBBMQ8rtXIZUKaE+qr4D5g//1TT0IA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "8.0.33";
-        hash = "sha512-bYAkgv8g2GYhHg2u1GP1t2bFix6iDccWH/twjmjh89Bl+4auwlEhuzx9CFP3ae5EFhAsC7GXclZSuUUrom1/gQ==";
+        version = "8.0.34";
+        hash = "sha512-LL28BkGTJlcDiyoGmG1hWlmq077vOA874a4LVmwpLVXGTwDRujrY1dRx59y6AyEtvguv9wO2uLA9o9AWyfkBBA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "8.0.33";
-        hash = "sha512-sK+4Xj/iglM4b1QnXeOzdJlQ3pFNKRJntXfzbryAGcAIzrL4BTicSV9m7C/iPvx+tHOPJzMGsafj1e1q5pfuIA==";
+        version = "8.0.34";
+        hash = "sha512-2D7qUIN9TJng4jYaOuHj0WersRfDHCH4/iQuzingKe92cCaNRkXorMG6tMWQ0J5LE1EAdYbwJAnclaQ8pZWMbA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-2qbTZeNSzhAd1ZLKf+2uvgDHeMUQtwCr3CE/0e/jRntFboFnqJC+TroW4qyAHBD4fbcovbtyQb1UU3j1SVy0ig==";
+        version = "8.0.34";
+        hash = "sha512-Zim0BQdcMp3DrerFeGihSHyt9r5LJxhzPuNm1QsJWdSQJd7wTVH75eY33zdhl3qvZ9SO0XvpHN1E3H31dGONxQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-lauK9wpQzwgl+Jtiqf89St0raLidfDlso898DxtG/y/xFzDBent7Ej3lwCe4HMot9nh/YxfvBfrjOXdeM2aqlg==";
+        version = "8.0.34";
+        hash = "sha512-OwzOaWpk6hqP9ZJtwdSni/7cxzOw4DVAM3TkaoIIyIcG8o4ydLMSAcaTiEQbg7eC/6jg83zZSWqMsZBEFKzF1Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-ZCNOE517K4hgyII6kyD5ei5F+xQ0NNXoptcXxDivhgG/xlcEqjG8gMi7FVe+CtWKiYxvk24kqsAk6VswioNXwA==";
+        version = "8.0.34";
+        hash = "sha512-IMezO3T0LCgjQpOrD60Ql0U4VkmHXL0did0RlH3+zv77tTquQrZZ1Iu7vcDW0mUYLazBHtHlxuhKvAvRyITBzQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-yk89lnQMbMLp/Bp3gb9gTKCNbY0g+UgRE+PfMb4If3DUL0wLk06IhmM/cAhi4+16XSZizDD97V2xlkGE4HNQog==";
+        version = "8.0.34";
+        hash = "sha512-6lZtDGVeKOaO8QpjU559BpGX4cCOXM1TU2w5XHr9GexCwhVjlRvDZl2u2PrvmLn3bAUtykluFFeWAgxRpNlubA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x64";
-        version = "8.0.33";
-        hash = "sha512-RUluuM9fngnWubav493gyFgE2wd/Ll7yeR+KPcD2khNKKWmtuziFziZDRLhVFHxAzi12swp8HOEzcUyyd5IOBA==";
+        version = "8.0.34";
+        hash = "sha512-BTpiaSq8pUUpbG5zP0XJOAUyqCD596FrCcqiwSanyyHSTFU5aGc4Z1br0lCQoTmDlsJQES0TfXcpU7/q83e1Jg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "8.0.33";
-        hash = "sha512-Taj85j+4gWH0ol/8WkGMSpeVKdrAak9eAJ/FvydOMCKQZDz1/sl2MLVRF5UDpmYzEjPPVsC9jVxKzeHMO8A+AA==";
+        version = "8.0.34";
+        hash = "sha512-NdHRXZmVCpc0GH77vCMGXBAole57emdCM5zeIXXjg2PBnpf/1Hug3/Dq600eYS9fgtDWw0Qe7bEBo3Lfbz3wrw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "8.0.33";
-        hash = "sha512-ca3vf+5DFHpaF92FJygSqzAYOFxMmnrSoKjxlNVjObJ49pK3vHeHpmtF+eVkjooyqMvkw9k1V/mYdhrv3cc1eQ==";
+        version = "8.0.34";
+        hash = "sha512-t0F6bXGyvavGjrHq/aWuIKBrokM+Q6SfSMTEW2uoGVDyimohZ32iq3aP/WkxXm6gHfJsUJeTDSAwO1QARdoZ4A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "8.0.33";
-        hash = "sha512-ESi5PadJnihcUI4Ibm5mD50OtZHiXg3aKuSeH8oA3zGZl6QOnO64SCLloqbd2HOmcZ/emNhwTAFs7Ale2fjYOw==";
+        version = "8.0.34";
+        hash = "sha512-XhwstYYPWyfUz9rAtTWm0wlysgy7HqLdV7GrEovpfUNWIB30Fmoet/EeBANFX/kkDOmDbVj0ONfcunaI9iD+gQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.33";
-        hash = "sha512-rzqPO7S4yijjfDOJ1ZzBXOrKz6wmm+HwoqSwbXHd8aYonNdofyrwNOwOVmYdYv7+4QfFHvJhnsCVoFASBn5xaA==";
+        version = "8.0.34";
+        hash = "sha512-dm4Z+RSygh2pzbBnUc0lOipAXFlevUo18fI3peewaew39B4HbpX/1MKr+9ubp3bkK1qI6Ra06oZZegTYsljAwA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHost";
-        version = "8.0.33";
-        hash = "sha512-Ak1me1CRkAsXfrhmsAykV/FPa/Vg4dLs9xthOF/3469yMOGAWqno8UTAwriRc52AeM3ySSsQiAabkoZE+5JEuA==";
+        version = "8.0.34";
+        hash = "sha512-baQlxAxxJI/SiDr/G+h1+9hr5BmveAPrE8NcEnwwIIz+NsWnEqCelVMbO+yT8EvDgxuAvLOTNvelzkN/3BqyIw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.33";
-        hash = "sha512-HtFklIJLckP8yj2h/1dcqFtZa+7Uo1/5kBvFu/OtlyKIddRVCsLgFlDffy7GZWR60S4THTrEUokENYyzGzpK9g==";
+        version = "8.0.34";
+        hash = "sha512-ZhWXiXzA/CMwnrKYHG2wdGUDXsg5ehHTSJOSzjIF4LTpwC7u1Gq5jsiv64DnrWC0lvlxAADPW8Sq0tkxzzkCQA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.33";
-        hash = "sha512-LbwKBHMLzk41e97d7sVc94TKcWmlN2+QTpUFrP7pu5ifu03cwvBnlIdY27bYkzoD7rum/8w2+m6LkTMvi6HY/w==";
+        version = "8.0.34";
+        hash = "sha512-5+TYkfs39yrIA3lJknvMoQ9FQF9YXupZ7OTGQJTigeNcwPAqQuvtRYz/RnmnXTtEN1lPVD6UkAU2qw/PD9R3gw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x86";
-        version = "8.0.33";
-        hash = "sha512-8QJQyRVh5RADfTIjZKsuEv1mrO0UKjRc41X9z7jXcmuMDeRwOhkqPo1wGXfHwFxdyt+ADcz/36s5OU2qHRoUKw==";
+        version = "8.0.34";
+        hash = "sha512-Ai5PcK93I/fh519b8T08rDViKWEUuE5uJBXq3jNi9idbZ9NGGAuD0rb0jExkkPSq94miukyFd7sRLdJ7AXUUuQ==";
       })
     ];
   };
 
 in
 rec {
-  release_8_0 = "8.0.33";
+  release_8_0 = "8.0.34";
 
   aspnetcore_8_0 = buildAspNetCore {
-    version = "8.0.33";
+    version = "8.0.34";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-arm.tar.gz";
-        hash = "sha512-9y3Ms8EekCfJOKWBy94H2fVjDDib4wpQ+rN0ErZzjMf8ZxFfluFtObgG+Ll74YLHVxzw/52lMHe2s54qPp4TNQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-arm.tar.gz";
+        hash = "sha512-nbDas111g0VNAGz7m/cvldfsYBqTASxI1gBU+3PT0tJ3BEVgKIbJPpgC6ED2hlPRDuJNiHhXe4oO9eE6hTOJQA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-arm64.tar.gz";
-        hash = "sha512-050baS950ams36ITg4Ju6dH2BvJGk6T/5JWhCZa8vU8zfQklRNpI3lpU6ubl7kdb0SqzbgRRbpGl1kCSEqiSWw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-arm64.tar.gz";
+        hash = "sha512-NHwL8eXB5QDBWn5Fvd0velSuoZZbCq4Yel8PIUg+Nl2Nyt0cYWaRa8yIVh71moCLCeDA6MqJTm+UbfC6Zo+5Lg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-x64.tar.gz";
-        hash = "sha512-CON8bNCe3eYBcPP2VTHxtohhD2kvneYhJeL3IXv/oqwTDJ1rSYAyZqwtSRapGid+CVwia4Po6lZdfeQBRCKqbQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-x64.tar.gz";
+        hash = "sha512-7PWxTYp+wyo2YvEx50xA+QA1NOmLJMaCwHwNaPZT0I+x1nybNJfv3T0nkBecvtqfyAsfiHNpZEEXGdlP6tqVMw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-arm.tar.gz";
-        hash = "sha512-cxHIlv0eq9I5HOsO3b9HEWngdclvjCS/8Nq7XPjdvrqkg3gytTRKufuxqxBIUqUXf8khGnfbAT3oKnEUsKMdrA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-musl-arm.tar.gz";
+        hash = "sha512-B16IzJ8+XAVkpUa+gC0fwv41LxjDYKoaVRg/uhZE3/m+hCum5+sdH+X+I03o1FCpbf4hQx6UOWcm1ZFIQdPKSA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-arm64.tar.gz";
-        hash = "sha512-a4WytwoKXNDeoTnOeyHJnwjEb8fzI/fCDpj9kjVFxRpT3r0ScpGtRxUviqjfXZWurXwe0XGaxwpSIIaHMwT7WA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-musl-arm64.tar.gz";
+        hash = "sha512-plK0xW8iI6bqkMhxbNxEbrHZZpZOddwWkPs8wiQDgUlZdd4QeyKuipsosQ4R1YfH9zThCT2aUjhoQXXUC//mGQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-x64.tar.gz";
-        hash = "sha512-tklrrymhnoV2KZ/m4oiOuUBoV7f1JpdBJDXGMHcak9CHHnbjHFanSqjdcoyAR6cihhvvsYMH/kT9v1mh3tPkzg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-linux-musl-x64.tar.gz";
+        hash = "sha512-2Lg/GNi70de9YvLbotQ/Bs/MujUbh1p2VGQ8HleqO0u6KXyCTlJFFgRXisMiMB10pwZSjy0uGVhs99FnXjPAog==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-arm64.tar.gz";
-        hash = "sha512-VNe9dIfXdV4FuRVgSGZIiC+JzVfSvBb+wd0mkWICsBUoWh9M/TDyxH/xTRoTa4KupUt1djD6CMJUCM1S0sstbQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-osx-arm64.tar.gz";
+        hash = "sha512-EADCbJvmVeEkZ4Vp5TmCyEF1lJyvc9o1FLI+1f05/o/QZn1AEkxlC2uXaYwmS9NMhFAFX3NPuigPD7lDtBc6CQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-x64.tar.gz";
-        hash = "sha512-g6KfQsKXWVkjyw50aR1l0HVKKD6U3GFquLkglCP1Wb40L8U5TnqFbVEmcMYcag2S94IDVZ4Efdh8S6eH5X1WIw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.34/aspnetcore-runtime-8.0.34-osx-x64.tar.gz";
+        hash = "sha512-L31uD6b7sdLbeAip2YQ02vCJ/sZUbObd6ox8udrOwVkWRpzzNSE/JOyQYqYcXUM2HUngIGMf1eHjIS2N74D6pg==";
       };
     };
   };
 
   runtime_8_0 = buildNetRuntime {
-    version = "8.0.33";
+    version = "8.0.34";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-arm.tar.gz";
-        hash = "sha512-gqj3jDCPyjH2Uh1HJk0IMUQ+G3SoGqLRzSOu4RJXgNfNIsRG+3tYGTS/XqmJ5Qw8TIW1Jwk3LeiZJEOJBiaxKQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-arm.tar.gz";
+        hash = "sha512-FEFOCJyg2Jub2et2Os3rVK0N2potT8QkgR3EYdI4CWnwjVbAFIdzlW3xQygSq+n8BdoepYKIfrzdKLrNPs7BGg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-arm64.tar.gz";
-        hash = "sha512-qbol6ucvmOJSM64gLW5PtmY7LI2iO82deXyJ6LHQH1HekPGZTccQGl/vVttAHAWvGExeJRqbzlcK3wRMTjrlqQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-arm64.tar.gz";
+        hash = "sha512-Vah6rwmEgbxzCCQipru+oPeWNHB2z7dMiZJoXLddmh0zQxPJsBPXJohghsIr4RojRZbtxD7LtQV/WFBCrLxiHQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-x64.tar.gz";
-        hash = "sha512-sxQDnTN6jFxL5qb5lxKiYYy+teGrfKx6XBy/HJe9NV9dEWuZMqjPxgSseEn3RjiJbroFNIksZRgxGQiroptPew==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-x64.tar.gz";
+        hash = "sha512-OUnFM7BLDyuO1/allUCYBoV4kd4H7KX/J5XD/+zFw3PIl3ziluoRJM7wiQ+K/rM2Wju4UU0RqRunmttcR8J92w==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-arm.tar.gz";
-        hash = "sha512-NsXfcryDgyfKXM2Hg7R7nZ48fVyUi7riDKT5oBBhgSLQ3imbahPP38Aslnw8HqTf8caSeZu614PRgWqCyb+Nng==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-musl-arm.tar.gz";
+        hash = "sha512-ekeimeHORmFH4rFrAM2jJrKJ/ULpeBx1Aj5E7XpCF9DdrFHoSQd4sDZkRkUarFmZCC9o6VeWfTAECxIDEWkHBA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-arm64.tar.gz";
-        hash = "sha512-ShnzRNFHgE1iYdZ89ITCFN/fRw/5CXUiuHqPaEsVk/u9PH7kmJk20NjWK0DeuNU3EPlG1Uo0MO1yG+WS+kU8pA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-musl-arm64.tar.gz";
+        hash = "sha512-x5LhCSxKSkhXp5dELzmAmCzieKcb7KRu4uU6J5QWZ3pI6sFClyZAgdk3NkKisODOfRtfOkyME0h/b6e+Sflbpw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-x64.tar.gz";
-        hash = "sha512-cNik8SaldFkQK4NyM+A+aONF79rVuOWjf/UAsOXs/PpJ1GXIkKTZdMp99+DTC9Dt4ZdsIe3iOc5wSwxsjZMcRg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-linux-musl-x64.tar.gz";
+        hash = "sha512-iXX3BYUEr4gAF0t/S5ZPM2t/g3I3/oER+YMDicLtG3azAd9kQ7Xm5VEq9trGEc+gh69wu3KvB39s0aE+vNoyuQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-arm64.tar.gz";
-        hash = "sha512-C+N7ZOofSWUbuqPdCOiUdpGc65i9aznSiINDnBbB2cvMz1zwH2fJEwlenyMjXcYhElpVGm5za+Tr3b8GDrgnWA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-osx-arm64.tar.gz";
+        hash = "sha512-fw7vVUTar8bnZ0+GsqxSkfWfGgYOVUDHS+X3/o52ZUKX6BZObNyY4Memu3bZV3V47FRSZnB3UVOA5dRdkhTZ0Q==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-x64.tar.gz";
-        hash = "sha512-uhd8Z4/OdC+ZH8XphbfiafqiMeRNNWIr4TgAy4scdX/9uD5uEIF8s8SLZPunOjAcLUG5HOf2BE4fZ582oOo7Sw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.34/dotnet-runtime-8.0.34-osx-x64.tar.gz";
+        hash = "sha512-CVcvXzeitp+duqGgG6o3DudMasNTykUb3g/deVxAwAgSZqmZBjbQfcUYAhonL/CXsIeN+p2opuxOSSdKnu5axA==";
       };
     };
   };
 
   sdk_8_0_4xx = buildNetSdk {
-    version = "8.0.427";
+    version = "8.0.428";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-arm.tar.gz";
-        hash = "sha512-MO0lz2Zuq6tRVWSqqNnOxf5TRfQlKFBuEyXEIKMwZ2KfQ5wCHAMcrlZ9govhxbhDK1hnv4RpNXXm9u3bQQRizw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-arm.tar.gz";
+        hash = "sha512-i45PyN1Zrao/jAh8XUCsLgy/XYw7iPGRDyAyrluu2pa6D9X6PRdUPyH33siCqmzcOKfV9Iy0tBEHdEisCl/cnA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-arm64.tar.gz";
-        hash = "sha512-K4Ud4I6Ukis4LR0nVN8RLNFn9um289FdLP4UP97R1bBdaxlrVFlB0iyX22K7Qm1xpP5uExqS5ILG6hpzN//tqw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-arm64.tar.gz";
+        hash = "sha512-vMEAkeQEuq7AHVOL6L1xJaM6gzhZSmp5WxA2EorOdHpFDT8UgvFiELan7pN7kRSIZ2EJFW7CyQXOMQMLrbGw8g==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-x64.tar.gz";
-        hash = "sha512-hXJWkvRl9QJLm0KhWaKdn3PoxXrZ6L/h5wKKUF0YAx1okx6Ko/neRBRbCBcN3ol8injhqhjUIZaYtoka9wldOQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-x64.tar.gz";
+        hash = "sha512-MyEruZor8AOXPUEQbH6P6UIIoSlY/2AdSkdr43lAPIWn3JGDpuxk37RN7XECllvgnzWt0XWOaOklG654kde3vw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-arm.tar.gz";
-        hash = "sha512-VbDkfaXd3uDyxK3EOmGf5DmEzlA5iu+7bYXSZXzYPZfe+nbqsXQtJGyVrbbZBF5MODG8tQZNOI6M3Ss44LQtCA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-musl-arm.tar.gz";
+        hash = "sha512-y2dShRhbb5M/4Z1RygvxO0Y965+Rq9Vpr8W2vQimicDjwmJnhW8H0y+hoICBO4ja6M+gUlV/ToOaobM/fUMF8w==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-arm64.tar.gz";
-        hash = "sha512-+52MlbOEt9mHHFReDRgrcYB7DwyxesgidiK3BwPqdLjeo/qmm762zFCg2auV/LIeh17mZuTirk93i02mQ5lRoA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-musl-arm64.tar.gz";
+        hash = "sha512-7MzXkMW4X5DGZBhL1AaIUd/FsrbsAmbQOaph/rNug2n7G2buXBE++iw1vlSvBWYbl1RZWySSA+q17jtGIjmO3Q==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-x64.tar.gz";
-        hash = "sha512-N6ZAknVoVgk1bAT9eFrFofsvm/YVt6vF+OQPwrQAHznRMenBwwc7qLS2kyM+v9TDaoJ4X4hjfzilj77qZWNHcA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-linux-musl-x64.tar.gz";
+        hash = "sha512-s0IxS87ArhkD8ISP7IMmSiif6mCJuWZGxHgL4/aY+mNDucOOd6SWm8K95sek5dUIDMY1PETW/XWGtvZMF0hZVg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-osx-arm64.tar.gz";
-        hash = "sha512-eXhrk/JJ0jOxXx1jONR5i9ccgUPyZ8XoTedsnrihBUkg5W6lR4973ft0uVHMWKrKEfvXgM8TQ1C3y3zctCqMjA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-osx-arm64.tar.gz";
+        hash = "sha512-wpMM5jY0FxZRQuVhCZLfFDCxz5P0tawxAn2mEaa8CJpz5wYu7QIAvj5KMtuJOpLIb8J4FqU1IeWwQar7oKoSFQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-osx-x64.tar.gz";
-        hash = "sha512-psbQo3CLFeIChfT2Yhlbb9J2498vyRwKOPMGgf+KI9XjIq2oqS6bQQNDRJ6rY10BswpPVa7vb4hGUaVZzOB3Bw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.428/dotnet-sdk-8.0.428-osx-x64.tar.gz";
+        hash = "sha512-Jzv8ofW1AZ1NvsR9zjVD6+glUQk04vuG9UM8oy4GkKgkJh0eVhqdMUC4+AYEjcGigMl5BY3gqWbBrMZyq/fAuw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -743,39 +743,39 @@ rec {
   };
 
   sdk_8_0_1xx = buildNetSdk {
-    version = "8.0.133";
+    version = "8.0.134";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-arm.tar.gz";
-        hash = "sha512-GsePE3w7aXxpg/QuYUrDZXiWOE3FDztLNmHYqw5QUzIQaacK797tydSEtCdFcF11quWkLLPtdoPQ+hz18QpQYg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-arm.tar.gz";
+        hash = "sha512-jtYEQfAaL+CHvDkPVnKzZ0C6ZvVCuHii6FkJ0XzFX2zJraM60mRL9+3dmmlX+v5svBekzapVWMz9aLSOfdzEzw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-arm64.tar.gz";
-        hash = "sha512-R5zeAooOsBegoUI5AUdt9OnUPJEvA8EDi4lPpMdT2ybXhH18zrsDh/SupiU07/kp96CwVbDtPbCrznCskWJXRg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-arm64.tar.gz";
+        hash = "sha512-olmNvWsgfqrti7H0pUbz9AUoVga6IwHG7nW53aCOB4m+5Rogo7uU2H96bhkefgtJMlid9NbJFwlIWTKnW/n6Zg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-x64.tar.gz";
-        hash = "sha512-Wio0w4jxf/s8Gt/sETQoxwFSdJwjwDB6tl0vF+61YSXw9KL/K7ZsmwRaHUJB6ieSbiI9aZC2zX6imzzt4gtqfA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-x64.tar.gz";
+        hash = "sha512-p+EFgRI6j8eb+oB/IM3exKsdGQsffuZNxpDQNYzTUV0zRi5U4Qm1ufVfb7t10WpU0B19NdJUZfl3ZbhsSNeXlg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-arm.tar.gz";
-        hash = "sha512-yo8iyH+B7pp+94BQEZgkNd66hucQw9vnxX7jevNueXyWSAuxjMt+HFeOwREyQQRhUHwSSRm1WxJRQK/YfXHHmA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-musl-arm.tar.gz";
+        hash = "sha512-Irmgv4BLXUIoIg+lYhgK9NoBGMVc46fH42466tJ/3cxeaV7LGETMCcBctETcm40gORXrV2xU/6kJOkZE5QUdkg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-arm64.tar.gz";
-        hash = "sha512-ZL2Eq/G68fJPCh1BLA9h46xgtO7cUxLoYwzBgiyD0sHBGkCwBt78mtnUwiorObRXtRMupY+4Qtnd5pGIdvBMxw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-musl-arm64.tar.gz";
+        hash = "sha512-nQppeTmGeMIG6s4OPYkGSeFXgzTsJohfjyv9vx8Xsil0AD0mvVUmhNsD5OmW29W7NYGovpNAwcWK62trfXf/3g==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-x64.tar.gz";
-        hash = "sha512-ioJYMqLauIi5T3zAWVmZg4XvjuJE3vNijP9i/u5JkCukus0NfCKQY85sZMFq+b/R3PKfem/XspsYKEpU+sJ3RA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-linux-musl-x64.tar.gz";
+        hash = "sha512-j+NL63RJ3lpflcYm6Hbf0mCYKYWCl2ZqoL+NINExgKHbDjXbY6FpotK9QB/ezIdNlVNmBBIZRLnUXzQQDksvWg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-arm64.tar.gz";
-        hash = "sha512-IXGE/jtLZ80mToi3VgTx90OdVlSc4drXpY18TH1JEGrQ67gqCMIJRZwQg6eq/RADbjRO2nto6THnQLUyRXDMSA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-osx-arm64.tar.gz";
+        hash = "sha512-zaH3/YbqDet2vHw2+alaXXb63j12E45P7FfdkS0xriNlgM4yr9eombjSgQBbKrFQ/y+EKXlCA3KoqcmjS6GUqA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-x64.tar.gz";
-        hash = "sha512-9b6PR0AZjDBLGZni3frlsFz0GBkIHTIvNgx0S0mK9j9qDhIdgwmIlbmQAPIxLmklsQFbL9ppVtJsQzQakJ6nEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.134/dotnet-sdk-8.0.134-osx-x64.tar.gz";
+        hash = "sha512-N5UoOU2iBteDK3vvHyJgN98MNM5hLzcFymA/cu+fbguyvj9ZrUJr/ntO1ZjBInPIbizorxD++9lwKdp7g0v3eA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
