From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] dotnetCorePackages.sdk_8_0: 8.0.426 -> 8.0.427
Date: Wed, 28 Oct 2026 16:14:10 +0000
Message-ID: <580113.patch.ae74afd6832e@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/ae74afd6832e98c86e5b5c4c1229dd75adc248ff
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e56bf3b11af537affd20d3dc0562e236df75b39)
---
 .../compilers/dotnet/8.0/release-info.json    |   2 +-
 .../compilers/dotnet/8.0/release.json         |  12 +-
 .../compilers/dotnet/8.0/releases.nix         | 586 +++++++++---------
 3 files changed, 300 insertions(+), 300 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/8.0/release-info.json b/pkgs/development/compilers/dotnet/8.0/release-info.json
index 28a913fc724d..8c61feeba94f 100644
--- a/pkgs/development/compilers/dotnet/8.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/8.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-5IigcTQVxHypO2yKGFyr+k+lj6y4Pg98MG479ehqsCE=",
+  "tarballHash": "sha256-UchyfbwrOtAYHMMX+3qqjlM+xLk2sl3T/qJbHYk+3+Q=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.8.0.131-servicing.26422.1.centos.9-x64.tar.gz",
   "artifactsHash": "sha256-450mVoMpI68R0Aor0yoQMmq4Sg39IDB6hJHYrz+ecgw="
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/release.json b/pkgs/development/compilers/dotnet/8.0/release.json
index 9357d13555f4..4efaecc0df97 100644
--- a/pkgs/development/compilers/dotnet/8.0/release.json
+++ b/pkgs/development/compilers/dotnet/8.0/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "8.0.32",
+  "release": "8.0.33",
   "channel": "8.0",
-  "tag": "v8.0.132",
-  "sdkVersion": "8.0.132",
-  "runtimeVersion": "8.0.32",
-  "aspNetCoreVersion": "8.0.32",
+  "tag": "v8.0.133",
+  "sdkVersion": "8.0.133",
+  "runtimeVersion": "8.0.33",
+  "aspNetCoreVersion": "8.0.33",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "56d2f304d0c8065ac4b8bf472e70905b6ce62f7d"
+  "sourceVersion": "7d1bf90885cff22e7da72b27e9848e42fd3cb1ae"
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/releases.nix b/pkgs/development/compilers/dotnet/8.0/releases.nix
index 350f4be90855..e54d86738c3b 100644
--- a/pkgs/development/compilers/dotnet/8.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/8.0/releases.nix
@@ -11,43 +11,43 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "8.0.32";
-      hash = "sha512-+AuAmhSvO0r9AmdexlU+z6H+lPso7kZKb/98WPeQayL6i1Bc3Fai+JZ7k6rMOI576kdGDuKRYxguDm/Bdv3+gw==";
+      version = "8.0.33";
+      hash = "sha512-l4Au1RN1mRlq9VZOyEVygQfuBgRwtlliXjQYapMlshSDSeJzfwmQbUG2JQpqJ+L02eTpwiwqGe9wygulIzRXHg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "8.0.32";
-      hash = "sha512-faGZGdr2CoO/16EYlzbaUVN9NJmcMUnSG6rLs4mNQrnP8ee08u3gUCWReMZpPWqL17SaaeQsjaK7EqEm9YTICQ==";
+      version = "8.0.33";
+      hash = "sha512-/NtEGPRoHOl0jUqcDKYg0tv85rMpSqerRe/FXcJVfHlA8a0Cu7+kr4BF//j1KzJFTv8TMH0zMi7KkalSp9cAZA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "8.0.32";
-      hash = "sha512-pilmN36NblR5jcrPE9RktFl037TKxJ5lO5QImP8oz67cF4vRSFxwS39sp2C1gJywyx02vOUt9UdtbRUz7S9H9Q==";
+      version = "8.0.33";
+      hash = "sha512-sT+TrpGAW5ohk1RNlNS+c7QI33CMS/paqBA++RpBvQhBe5RK4qCeYGVQwIvSjb/v/Rh4E8Qv3T8iyacXeomHGA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHost";
-      version = "8.0.32";
-      hash = "sha512-aGtTa1Sodohy3lSuYpvvz3jkmFEjZt9bFCOhPMcf3lkgu7iAlsKq/8AV0Y1Vd7MyEd5cUVlK+Vfj++3wAxlfng==";
+      version = "8.0.33";
+      hash = "sha512-hLPAjBiAXP5XBMKoah5K6iGkGnHyQkXrRy/JoeX/+RrFKNM2BqvjY4MNUhXS7/KA7Z2b/clMrCnTahm2mZ2D2g==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostPolicy";
-      version = "8.0.32";
-      hash = "sha512-XKyHqn8rPieMlklHtZUkFBdR/jF/61AcLVhZ+YwuEVWij7p3WDcJNNnabjeGQMrqnekCkaH5QR5Owuv1ozn2Sg==";
+      version = "8.0.33";
+      hash = "sha512-h0YoXYVU+trTSGFGzPuMiVvbprboX867Ylr1OhcqjilxvuPcj+paJs1mAJEm5eFTGL/xgAoxHFPryx3dZJfmHg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostResolver";
-      version = "8.0.32";
-      hash = "sha512-PV51b46GIJXJsuf5KxnPk9rTZs6ZKWIw/otOdVg+4aUL50t1iFONawCy1omPIBvxQoEXggnShm3BhLQEy4+b2g==";
+      version = "8.0.33";
+      hash = "sha512-chIW3I7Iyi+GILDI3VAZEM8y6xNex6Nh2jDUrnX3dNYDI7wGbPlnaHS7VzobqXt91yJPstGsdW1V0l5gSci5+A==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "8.0.32";
-      hash = "sha512-m7VfisSYqbnCjK7ZKKRKP8xQ6YaEBiN49Tqq9tNt/N0d8hizvyrDUomQgduzmYsQfXeE2dXwD4AmSupjcxuy4A==";
+      version = "8.0.33";
+      hash = "sha512-p47khTsLIBcxuNYHfC32UQemdCNeaMgRrVhSKOD2AKyWVpft94TFgRuT/j3LI0HwIHnkxL8uIsQXeZPnOOt5ag==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "8.0.32";
-      hash = "sha512-XGRrJYyifzbnVaMlqxfYrABwXuL6w4+rRJPZyRTCDq8ej5Yy9gEoMNBoaqPEyUR4bgsXSbeLqjbj1u2n3crOog==";
+      version = "8.0.33";
+      hash = "sha512-vtHOb5B7NHm4HenhxTYi2TP18wvKCSYknMmS1fKTKW8xWPYkzc240HocCrSckaBFIjwkSj1bA5VsfPJF7emexQ==";
     })
   ];
 
@@ -55,118 +55,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "8.0.32";
-        hash = "sha512-daUQ6+bkfaOGd8SkgvZWoMqVcOp9VyOUwomBeU98mdckz0zDbLNKifw0CkOSM0WSynLna/XbQniJeKhEDclatQ==";
+        version = "8.0.33";
+        hash = "sha512-JEoqx0eGKFG1bV6txYtR4wJh5HJ3G8XcjunCltGUrEHRDCwnt9bkmPZZjRiiIx4C9gPMd3c653niCWH+nUK6Cg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "8.0.32";
-        hash = "sha512-eFNiQbRSKApdyZZw6u3Cx6dSD9qDIxlCvrFhbqbXBihvXrBONrhHdNgyg9NltasTIZIq3uaaVY0r2qXuBc4opA==";
+        version = "8.0.33";
+        hash = "sha512-e2RWU9+/I6kaSxD0eJB59GxD9uhu87NXJhSHBUJtH9NxDM5YJHzcy8pMQyX34bOJYL1IxLPdvmzZTvBO4LLoyA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-6sETB8xc2VF/Do/ESkTfBuNF7XWC/g7LIJMzL+hDRYJsqufRYznEoXK7aJbGn5oXBv5A/T3MgxCCIb8b6dOBIA==";
+        version = "8.0.33";
+        hash = "sha512-bmW7CFs11Wk9SmKd3oPeLtBjF+0P214Sm3KdBxttUrBUx55dyjYzzMYWk5ECt530VBCtwWc/G2VSdkodGKfC0w==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "8.0.32";
-        hash = "sha512-jLmqB62vnojP15sYB9o32csCEm2+Um1WUfLECzjFRnennWnFQf3juz1dRwiKDiB3q8UmnoAhnDx7MxGy5hnBLA==";
+        version = "8.0.33";
+        hash = "sha512-oxxlKm277tLRewZxmdCxaxCEMNB/F83AG/bDPucvfuGjZCCEXbXYAagbpdUvdcIpXA8eiRTxVDUnGHbt501cVA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-ULX7ACeDY+kr/2Hq6EDPhsxvGXnFY2d13FESgC2maVxi4YU3xlcdCW+8BaPfR1VCZ47wKW/f/qZb4ytYoDFtWw==";
+        version = "8.0.33";
+        hash = "sha512-w4uu16OI3sucx6F5nYRJMamz3U3WzFvuQeFC6Ahq5ky3l2R2YpnBfryPu9MxEwjl2Cmx2XnMYV4JX/RUxsUHXw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "8.0.32";
-        hash = "sha512-Qr6l5GUS81cOYZfG7ENkj/I6szPv4yMvBh9MyvAwpW3Q0mEljI1t29j+7Ezl4KePnDjFAfIlTxCqtcqNC10H0Q==";
+        version = "8.0.33";
+        hash = "sha512-IOuEOfqOZ6bs7sqJC+4XaBs/Ts1457k0oXheQPywClO9SOmciOF1GpAkSx0T+/5hjsmaaVIWNKmbJ9X390N0/A==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "8.0.32";
-        hash = "sha512-F7AxGbYV1GM3MtAcbWzA0OaFlP5/jEamogDIRrzVPXZ8qwMb/wvFpb++naZoo5Of0vq8p00+65eHKA3k1dsyVA==";
+        version = "8.0.33";
+        hash = "sha512-PjMYpxnpQ1cHICxrxVFeJAPRwobxMYnz2uSbrpKMZKAxhuFOy2NB8B84unTpyLRnA4PZkhbFrlx5bRaynBrCZg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-AVkYt6bcYRR8qy+umqDgzzO88uu/cuzOHyP/qzlKoEQMBMxQ1fRhwg9HSwf1Yt3BNP9SR9va59qQC4cSD8NG+w==";
+        version = "8.0.33";
+        hash = "sha512-ECPxV6TjjBJQIQYLvux2j9fuzL26O/Tvvu0rJU94Rb2mooc42SFpDEw3133h+ID6SF2C1jAwTV5MTBzYhlA+5Q==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "8.0.32";
-        hash = "sha512-SjkgDa79NPthEDtRJ7uhhT8aGXi09vtpQjWZ8v1McLhIGknNfmgVxRaLKVOlPbJTytEIrDRDMamFS8y5nN81KQ==";
+        version = "8.0.33";
+        hash = "sha512-dGKYYD8rJU5NAQOzR6AYQKoH9KyLStJ0qbzXbHuh515+OEzjXafFq3+n5a6g4wngCOxcG9sJZpnsIsr67Y585g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-tVnEwIiQpdSeT5hH8eVhGAYXU5lZvxqtL5U7zxFW6/FRABMcdNK51gAzGL0P8sezib/3aiwRXHXOVDhn4ybY1Q==";
+        version = "8.0.33";
+        hash = "sha512-vAB7p5ZvGWtHjEl1s17xkxZa8+yGtXc+yiSiyVWHXLzF2lB7p55QKoZdYX4N2qDQSVeE9ziocI/8nGbVAFNaeA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "8.0.32";
-        hash = "sha512-0Z5OCSP7XEEq8kvOSMLHWlR8a1bWQwKvBpTPoKWrnynrAIgRn8QNr5Rw5QnPKPlJBgS+1f1Gdfd3OIy8rh1Sug==";
+        version = "8.0.33";
+        hash = "sha512-cFNes6IcxNFRLcNYM5Z4bPMpzvlEpp9t477Bn8cPI2QigCXVK0AgbuAMpsdLrbo8P/dG71q6l0ZVh4M02MXkAQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-cPnrQw/XYyJLvUj1+Sr9zCNM9qWfb+//VRNYAzPmiQV7sTyjP0KTsMVycFEsFrRpsk8p4rPmincps6E6/twW6Q==";
+        version = "8.0.33";
+        hash = "sha512-MBjtyyjGezi5+51hKo2ceOl5Z1kCxc+3ltMD7almtrxdnSPvkBQ7edr92VUCljiet7SOTj39yNCYQAEj3OB2BA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "8.0.32";
-        hash = "sha512-Ch0+DJ7gugGcZ3kMFVEJCmuYx1/nq0MmmXVhc1LjSCJhTYUjsy7O+klB6bQp0zm/ZenmxnjII6VwuFZt9kp0NQ==";
+        version = "8.0.33";
+        hash = "sha512-KyuC0oi5UAcFOJV1eibi5gDarSXRrSTCgRjAerdvpm/j2gpN+4wUmjisWc7jsWtvzPdia8htiunfHv1dEcJ8RA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-7jUo12QBHMjc6m3O7sUuaZYlJ6p9fe5hU1fzRRVwJJQy1P7xgde3M0jo+1orBofB+VL63ypmMOcSs1/SD+xqmw==";
+        version = "8.0.33";
+        hash = "sha512-v1oFPhZp+64tDaCA2QPJ82gfb+rZRgKJ2Y9kzSTtqgCg+5pjdURIUEOugJ2cMHFCCbx6IcMbj/fj235iozN18w==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "8.0.32";
-        hash = "sha512-qBgOCr1oIm2s1O8wq7SIOq6QljXt2i6qTgGmSWk0t7CR1lXdUessJ1C6u0QF0O3W7S+hRXiS3bf2i9MH3bHfVQ==";
+        version = "8.0.33";
+        hash = "sha512-S2hs6cZR+iJw7li3S9fE4Au2RznFV6Z3YRFhx9+3DXMTQE5ilEX56Zq7VjGnzwZa6SASZBifxyIYwkb/OUwAZQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-G99O7q7UhDXAUa/wDdyCVmOKUjVses/8Upf+qJjlCnMBLDz7QQITlKa2gGJ1fO1o+n5opSkIA/89zbjrj0MKcg==";
+        version = "8.0.33";
+        hash = "sha512-4gL/mZ2Z0ryRhYs93I2ceRwx7fN9Q6rjLpDpBDDZ2GWCWFbmfA/CM2lOnnJK4w7hKJl052g2eLfaPC1oE5lFGg==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "8.0.32";
-        hash = "sha512-w1WmIArP/Ng+CFONW02UYilp93JL1ftmPSK3HeqemMdynAfffX67aJlKVyCCLpjLNA4fy3lF5tiVYiGRhsQgdw==";
+        version = "8.0.33";
+        hash = "sha512-eF8yZrV2orNaTWp6XCyKL0LHeDMOxtZio8D5pgrA5DCQX2U7CrqWKFkW/F+mLRQ3j+TgHuWhhEm88kAxe1FmtA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.32";
-        hash = "sha512-e2OfUeZqV3DgXJSRherHOGxlDp4yCcdymKfZMr6VqRb7yfXlAb7Du2/kaiMxxTw50F1r0uQkPJULkbwkBbrhcA==";
+        version = "8.0.33";
+        hash = "sha512-WVmAhjrBqhUsk9waZyvo4r7mwf/wqImbPhy+d3RnTp6hPlNQqFKI4D4HHATmWjkqcVzueIp9q9oMTvwcLvsqfw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "8.0.32";
-        hash = "sha512-lpdxpIyE2L47TB9hut693j0w+0wv0MJtin4hWhzoF3+33+wh2HgUOBSrNNV2RyU8lbPybf/xp5/pLvfdR2DLSQ==";
+        version = "8.0.33";
+        hash = "sha512-u0jlbL4dxtVkrZNIrrCurXVjsngapE5WNVIVGOn/8v+xVZt7vO2d/kvsJIHi2IJ7KnXOdtzzzLhQtwSpVqk9ag==";
       })
     ];
   };
@@ -175,566 +175,566 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "8.0.32";
-        hash = "sha512-ZA79DFBoT7OD9VvY+7JBU5IL1XzGq7+jTlXKQfz5CWBpkE8C8HhglwmQySJsUcQtfjDNkQ2aZn7lPuJsgFQfDQ==";
+        version = "8.0.33";
+        hash = "sha512-gFiXkHLiL1RC+99clQPlCkZd4MYUzDYukwEF7EoOQa1xTBdJ0qBYbhAHBGZRDOnsgkh30KU/72PhvwU5+kokew==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "8.0.32";
-        hash = "sha512-sy1Y0IfTPLco+QY95DQu+fJXbQkozK78Y3F6FPq6SGPRUcqH6Xyl6nIsmz6/7UsGwinAwWNffJTb6pi/5CF8NA==";
+        version = "8.0.33";
+        hash = "sha512-HhAK989ylXV07m9gIjGbKEChHdtTteLBF7a5GQM8motqux33LEqgcluW4UWOk2CB3oOrc+2fVxkx4e0HvaIkkA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "8.0.32";
-        hash = "sha512-lp5J6kkZEMZHNvRepfL186Jz6ge2lCfsvvJI6l54LXHcl7u1Fg9fp3NqMwN6HmxODCNvpQPav3W2Kt8uA5xlfA==";
+        version = "8.0.33";
+        hash = "sha512-IZCELpChRxJdvl/UgCtBwPTONylahZbLqthjeYHjt7hOwWSKEbgNoU0sD1HrkfaGE4nB91FMgCsG+rdbenEt3w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-RjFLIkVAtDjdE3EfyvU0m26/uKYyedWa0ZJ4n8JBHTG2RVt9qJ9Dxo8XSMfTqLOq2i3EKSwQ5lWIwOuNF6owGQ==";
+        version = "8.0.33";
+        hash = "sha512-8lhz45+l7PspkLA6EHhiRn9n7ytctKGyi7bkTV3MRMXgC7R//QhejlJ+AjcH++Yr2Vy7rmXR72uw7aTHRwcWqg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-xDcpMIbo1dygN+/B/hfWSilzSTiEFiOmn7Zv9LzgflUGJOe1JgWJRny3vwHfRFKP3WTmUNzLcTgVaQJjfEnV/Q==";
+        version = "8.0.33";
+        hash = "sha512-XAAcLsKjbibmVor+dY1TcM0ft9u+hVZlKov9h1Oq1RDJmrNw1VU/5JnyIRoaGxpnw7AA+DWFx8LvtInZo+RlVQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-G03ORRPbGZ+E7GL+SjGOFZpU2Hiiy8/ZFY6TLYsCE29qTz9R48s2dpDgKxrpeUiTVYJ7+u8gmflVFQrUtRZziw==";
+        version = "8.0.33";
+        hash = "sha512-HE2M0KQZtxCu78rAH7HEzGNUkWBXqmaVC3X2vmqnNZfB+CEFFKrX2NQtqIo/V/SyBGz+CktPe0TddnRUoYRNIQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-pn8mRpxXDtYPWs9vJewNgd2yPEOdbzz0uA4QMpUHAFhfELZYgDRcDC01SVySnbO66Gxd34ypSj8yNybGGEk6qg==";
+        version = "8.0.33";
+        hash = "sha512-72MUQPYDjdfST3pLm4ETy8AoOS+PXK9nL7Gsu/iBTCh12J2yvp2jtvLPa7fgL/MctQb0GV2TE1oINvdrhRWeiw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm";
-        version = "8.0.32";
-        hash = "sha512-fDgheX4OZT8VT7adBqe+AV1xchBZIrRzApC3v125rg1f01P7gr1OFQ5UtmNBFnD9O+/Plk28ofntRe1YJ4Wa1w==";
+        version = "8.0.33";
+        hash = "sha512-wVn5smVohgiuridGObez3WwSicQQsqjobO/zwYAj2wZkQnlK4WXTrPlkZUbgTZleVCnnpDLAkwOFKGA7VBf6ZA==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "8.0.32";
-        hash = "sha512-c2gRtqH74W+bFuJxPK7cKFnX2mQ8dKMNIE8dN6omVTaezf7BRzeU4PnMsHj45bkNy585Rnc9ffAR/+49vCkjgA==";
+        version = "8.0.33";
+        hash = "sha512-X0a/xbHzTrmjrkXkLWMB58jSVqpmzyzO5xslMWQ9WPxBMgKIR0Fhl2Ydd1mqBlgmtfPTUv47GFS3Y5Z5DCL+lg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "8.0.32";
-        hash = "sha512-VyeI5EJ+0m3dklHXYkQx6iRr3mJIshLDv78Vrz59uega76s+83yumpuN1Q+hVTLByx8uh6/uh75v4D5emTDovg==";
+        version = "8.0.33";
+        hash = "sha512-PCwuxnYKU5LQInYonBrl4FWHxEqGwOSvgVBnJ/cWWQawgbvNIJRqCN3iU/P5HHPpaA8bGs2yNicFKe1RO1Hp9g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "8.0.32";
-        hash = "sha512-xEA8rqX30Jlefr5fJ9dcqlxmI8+0up0Z8n5dblicDqviH5WJLg2ZK3YcXvJb+/1MPZ7srqKUy3HXChBoYcl9hg==";
+        version = "8.0.33";
+        hash = "sha512-sWbb6vpLVfSKgPiKzDGMLBVWh4T9iExHSktxwsRk/TvYHf9etdYQzsL//1k48pow3RPrP+poO1w73MY2WqYNHg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-ZPbXOo0XwYptAUYfT77ATAbHPFj8bQYZ9MzoDLjlYv5g9u7don7o+Sx2mo/tF6vsqd24iGK67yzghx0i1kol4Q==";
+        version = "8.0.33";
+        hash = "sha512-vXCRV5t89syWjrPbh0IjGEIiXAerPcFyEjp5TU78UJqyN8b1bS9OSZULniflue4oYGJDqC4icQt89A5mRVwzkw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-Ne2s0Asx6V8W3W+AV1Nv+nRmS4Rw1nX3zK0Iw8SVaf3INz6I1HuUy44jbSxP9q5O6IpeGA68Bgsq7O9GYQQ2qw==";
+        version = "8.0.33";
+        hash = "sha512-If1IjrcUScipsgFSnQ4cD2jAFJ7kq88pLvkQyZBsM4q5JED3bHpOa7OmqHC1agXyWyLSLIfvnlYYTnzUkuAGeA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-btCCZWCsuDruO/MmYmBOs0qRsGUqDYQeEl7QEPGzFy6o0SCJUYSClX0OFLuiXcB4kwCadYK4A0xZE/qSIKpWig==";
+        version = "8.0.33";
+        hash = "sha512-h5bRaOYIPLdxZURFConjrq/T8/l01lbp06IQgqqMeJAPnwffVNWMVU1nt3sd54hGQafsjO0nRpeWydZlwztpCw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-yd+qbgQYUGcPvCfxMRQBLKuNH+W7aGM8OsNbCgxMxSl2X30ixk+R9BsvS0pcRNaGSqPG13vFcbZWOndVff2Qeg==";
+        version = "8.0.33";
+        hash = "sha512-fkZRla8n/1VBuHkpZa0yWyTmZmbRJLyAkSCkmLbf1GwMyjfc11jJ3dmyv0bKxz/q93WO3BkMo/8h2NHVcfqZvQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm64";
-        version = "8.0.32";
-        hash = "sha512-XjO4qNaHPMTVxJQc8moohUNPm6ZmCPcW1+7y/tYawXmIzyRDO/wkpIS5LXd+57Nqlfb6X8lnYx9EayKshx4/sQ==";
+        version = "8.0.33";
+        hash = "sha512-jyTASDlWUWyleQOypAa18uE91ijz/N9gtvcF3Bi3D1Dy3dukSnAvNCWCX8p9ck/ZsAEAWB7JWLmQdAcmh71SeA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "8.0.32";
-        hash = "sha512-WgaczMBRf8SjOn6kBQ2riAuBrwZ4CM2FuAI8/EGQGzixBM+jeVvAamuki0e97/1DkzZh2Ecn4ox2YppNRLg7zw==";
+        version = "8.0.33";
+        hash = "sha512-KnoyKzoQwuCBY9WNnj/Wsxn+7UlpLabt9/j7REZs0LnxZG5HsX8vqY1jZuEH4byZZhTA1cBLy01IgnFlTRDgrQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "8.0.32";
-        hash = "sha512-xM5QmPKpgWNGi8rvaqTQJVTncxiYDcHg5ByjgvLt3aScd2AbB2o1ko48/qU/u7XpPSDygOWQNHSpRSz58O7T3A==";
+        version = "8.0.33";
+        hash = "sha512-Lmfpn4KWKEoWz6dUXymtwcJqiT5VZ0dpCvGYgySjb17mPjVNfkbXavguOCVPb/+HYVBIHsB0skvzqzW9wvNt8g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "8.0.32";
-        hash = "sha512-kPAbaMfIH0Q7ATLtkHEjIgrfS+JyshzVK1W1mDm47wbM3r0TW2Xripasb24F0EC0dqMSKU5CkG5ffmhbQY8vcQ==";
+        version = "8.0.33";
+        hash = "sha512-2ctqCMiqxeGnlc4mbFNEzxp+w2svSaYKRIN3U3Vq/C1p6gahM7HGUw6NJBvSdG7ryTPWHUlArAe0PGW922xZug==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-4/wpNL6/em9hZRI5tbZEuVDvrjq5r4vsy3ft/Rl5RJtXmit0WChHmth+xEQkkTjvWx9yigBz7kUoGBR2XOahAA==";
+        version = "8.0.33";
+        hash = "sha512-9DR8OMPYv4doqgIbUQaTx5K9m8p4+QnxbQBHPtojW3GaSc6VQ58WfcXmGyJqTLzEm8uNaex6Dq42LIGxoSNi0Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-GNNIc5mJgo2luX6PxkEr3C2WL3UpyjLpNwV5CFgIhOpX1Riao8wUarb8dvUtzmJxWlY9Mq+6SEAQB7CMFdDLuA==";
+        version = "8.0.33";
+        hash = "sha512-ROWi+yD2lT7GPuAYZeTJGmLVvzHsY6Th0LXn/MTkKLpIqygrd9RxBeDPxpkrEYFpSVzlaaDbjbIsnknPsgkSlg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-1Xx7DgF3YpQ+oafv5qZjKpe4PFyH9x/bARrBpIa7lm4Is9q9IfovktDULp1zCEO3CEYfEsf2K/WkEMzfBp1lCg==";
+        version = "8.0.33";
+        hash = "sha512-k1MC91PK5wNJ7t/JpHvlz3o19K/pUrqHSoL+t5jLGnth7maUTnk6xjXPEYqYIjpOskTctIWV3gy6JqGFIKKefQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-ls8oN1qxZhHNxtVDY+LWtRjqcidNVbiB0Hjc0bw/5VVVyntU2WuxRZh8MFGCc7H0WH5YDQXNfVsX+16aQIy25w==";
+        version = "8.0.33";
+        hash = "sha512-HqU8QGrxVhbawtnZqdHZK8W86Sqxggwbn5SYbSYhSYheqmInkyLvsYFvo8caNKQbBVluXTSA/eCQXALCwNmP5Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-x64";
-        version = "8.0.32";
-        hash = "sha512-uP6syMW8GQDYOLY8LKSUe7fG0ggIxY57TKgn7cWFi+D48QT0D0yFJR69I3f7pwSH48tca+ZEPg+k0/zQLZbluw==";
+        version = "8.0.33";
+        hash = "sha512-ikDXjSbRJMUjREOTGc/e97CcSxe0t4hQfvvWrg+OuEhrhZ68oDpXSThbdTzM7zgKji7CpJQ5tYkCIpw/+TBLwA==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "8.0.32";
-        hash = "sha512-P4YffxKasq6bF6/fCiVtjwvIAwTfqgM4krR/tAw23G0ad+lP0XziJUyR+vt+9W9vzO7hqL0R59GgxWQE7k9T8w==";
+        version = "8.0.33";
+        hash = "sha512-PFFGjfmo7yF/fcLmNJzgTmSt9eEqEIcv5YOLsRu2PB/eJTYlFEIAX5uqBkPmrjwmiwEIgeY3Tdt+wS81eOfEaw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "8.0.32";
-        hash = "sha512-bCaMVH1zTaObUT/YWTZcwB2DKsns3MtPWicptXMFyB3Qj6Wj+0FLOkshyu8zOslCqsxvMBNJoOcle9OMi70qFg==";
+        version = "8.0.33";
+        hash = "sha512-FhrnOdAcz1r1XuBk0gjbEbZP0CuZ/iSpPMFz6WZcA8k1F6Swyg1HF/YlocelW8YBgpEQcs5j8FltDOV34P0QcQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "8.0.32";
-        hash = "sha512-1cl7WPE/atwH0o6m7T36/a3HI3vq4mZC46umcIeiEmK2V+zS5DIBU2KsjAs3c5FCXb2RyVSh+kVk5V7c8LZ3Eg==";
+        version = "8.0.33";
+        hash = "sha512-8YgscvRfGJz4AL7eiR+T77Jmjoccw0ZBm94eyTsgWysin2cjISN8krLxjOoIO8R/gYeRtuHl9ctj1DCy/sRXtA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-NEDtU6ovD43rmo99DZtb37QLYHdKyTQQvpR96k3Fv42klW4qcv3SYVCa3DUdbdH6ZlVgVz4lOGZ6c5zmwvL6vQ==";
+        version = "8.0.33";
+        hash = "sha512-jf/WCKojVgd7tybZ4WPXjkDeIYvNRgTXEK2lz0fv+UT35/fay2sY0r/RAacMkEXDnKwAAZT70xS9Hqr1iUXMGg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-B3ku0KqSVb7Usi629yRJY7HWKKwd/j81Eyxu7DdvdkAEWKK34LpEk4HymPS/HWb5A2CPBwGnjPFEIwvqOMCOQA==";
+        version = "8.0.33";
+        hash = "sha512-sWBPhAqzoEfu8/GXFKLL5mMYyvqsPwtyfUgWe3mCv7eTtbfLk1rkJMdbyPi9/WgbM4hAoeGvfLfwkwQLEG6UJw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-LkUJmIRUfCRLq9y+w/eW8UTZJFTj53Pnqrw70GuLG7z3FQ5z8OIgWqPl5vHpX1/XZunUfPmhEO1S1pSF4F7pmg==";
+        version = "8.0.33";
+        hash = "sha512-TZbfUkQrFh3Tt2LuSODiC8iYk53NQ6dRgJK0ygprDv/Ug6nC0o2ELAazpbAUn6w58dXPXJbg2TL3A0737a6BGA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-quiMFi2X2kaIdZoB3RoqvCxsjXym3n1UIase9ijF94IPf72GuqChUDqbx8zIyWrNqCLPs4s8P7KUg2hCDdgt0A==";
+        version = "8.0.33";
+        hash = "sha512-+VzUk1ri66YtzXHa24x3mZLb7LYf8J4cXVH5GXFhYCRr9FSpmg6gZ5vWf06ZSoOGoO0kGxuq9Jj+bc8nyFsy0g==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.32";
-        hash = "sha512-bgas/jkycn+jEGP0fPytjk/HCeBE9yYWhLFW2W2RXJYb3uFz0BZpicIHy1pjaEQxXKSdMoeiwHRHOcRUKJtAyQ==";
+        version = "8.0.33";
+        hash = "sha512-Ch8fwTklgR97H1mmbPYWiWV+is8hNJ6iMTK1pWn0CH2x7md8rh1qy6udkE+R7xcJ7BVPaYkuml6OJ0TV/n8Zmg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "8.0.32";
-        hash = "sha512-uj8M6n7e/2UP47Xnr45pw2ryGb0OIrJ8PTAr+epTXT2tB8F4sehA2vfTlIrlsU9fHLwB9rKQkUxdnm+j2D5xIw==";
+        version = "8.0.33";
+        hash = "sha512-kx8AD5O2Dipxrl6zF8lxgTw5imxRd0Arslkjt9UCDOlNdBI8YTkL3dignN+C/rDdHEKn0LGke4biodFQuzVb/w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.32";
-        hash = "sha512-Wq3Ip+QR+0ujFoZXuvt8vBsf5PkaIkUne0Nt0KYBwGLvDpqWQzCGu5/s2s0eoVjE9bGqEyJ7YiAlj3jKAFT+Ow==";
+        version = "8.0.33";
+        hash = "sha512-hd/agqVigShnrgQqV/lmUD4ccjzuwuK0bnW1eyRMUhHRK+tDXeqTXtg88aC+ns9qneHU0iXOPEXGiiJquCLbNg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-PiK1EFLJTxhx66PUNY0T+b8FAdpd2sczuWCOAZWzQysHfhumukW8YLmORVAJi7jt9ois/6f8Vg33t4xtoCXUVQ==";
+        version = "8.0.33";
+        hash = "sha512-E5jRSHk6a1hBDeW1hfqHBXc6Dxrwwq45V+Cvs3+kaJGj/r7F4PL6fqQXuSsxYJVdgFS+TDGDg8GYljcyVp8kig==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-+xFYLFOU2xCYXjNw2Cv9iCfHOAuZRxdUk8ZfBTZZdAIAdNt1iCHlzNSz430PwFntTO7ZB7LNyp3THzRbfILIcg==";
+        version = "8.0.33";
+        hash = "sha512-BDsEGHxLxaw7nDq8fNyauukOEZ9tPTcc3SoMpYgI33DlYP3ocGnMBqXO6pl2KGWYaaIAgPqOwNZ5nrB0JzTm6w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-EpaSn6BMEr7PMmqhpnN/26TWyKb7Mo+NNkLukjKG9UcVAaitah0coHMPS0E9Me+gPwYNnjCQzIxRaN2Dw+cJOg==";
+        version = "8.0.33";
+        hash = "sha512-F2quvit2b71xKS/8tc7hGZLyPecyb9aq+yyy4kfN55KreuUJKb+JqypbbK2W6IC8h4VOq3a6RlRaBvpqLumLOQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-EHi2yVz6bGYSMbmv7eWhUkWlZtyeBWQ7wJ+uHMywg+a37cl036xoKA/CLAXja/aAGzcbmMsBtmZvD3NUQXDnTg==";
+        version = "8.0.33";
+        hash = "sha512-+22YBXMHz2HhpIhOmEi8A19NVmc9gGahUZqRF5I9WCsbvSAuyPHtQXmuCsfHDgv5wcxQ5N62UWvFG2D5apCI/w==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "8.0.32";
-        hash = "sha512-q4z8NGbgXxgrueN539EIQ3r1qZwAxTvvflDpKT84BO0L9Jd22xwqINAiDsegPvV1ZcVPa49/y+MJC8Aeub+0lw==";
+        version = "8.0.33";
+        hash = "sha512-TOgXs5YzBo0QTHA6dR3i7qV5YZPxB0DJ7TkZD0bFreNeb7JFPOtW3TtPkn5V+XbNlg5wg7vcufGbQAEsLgubiA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "8.0.32";
-        hash = "sha512-EyS1BCY7Ey1fBgr58Ep+ZioJL+xM2Tqap81eQUr3jfDM2VPiLAflkjCVN1ix1Ul2IVGzQTvqLo9a6xPBn6pVRw==";
+        version = "8.0.33";
+        hash = "sha512-Ni9nBRpG1rZ9fKUUIfV4ep88EW4GhHrJqRqV9QLfAo89czduIFdtPVO7gy8ocx7qDr9kFLylZ4SwpDZq7lf5jA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "8.0.32";
-        hash = "sha512-5nSljLWLgg9FLc4Bs5oqttqXjI4jFLyEPg4GLLl9Y0rhW7aSw7bzqFQkiDGeIw8oB1y1W4OvGW0/9z8VJYcAWQ==";
+        version = "8.0.33";
+        hash = "sha512-PtZ1+nJlVokdwSq8wuEKFZKlla0mmqIO69/Skq75BoK8NhkdYwmTKvVl05bK5+Zyar2MRXd3jYwpIQp12Y0plg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-xKIUxFI9f8EH9wnt+JEZwPCNbtIQvxNBWUNJGHj1/MM1H0g1r2/7/uIBDr1voPnmAKeKNi4zHBiLBSar7zvOyw==";
+        version = "8.0.33";
+        hash = "sha512-kUcAyShnaVimsIyii1uaAfzL06oqKa6/KJddP7msEtoGLRbh8CP+UA2uTxpLV0aKwANkkNh8y1Ziu6gIlAeg7Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-KtGbOE0YppnwkgMcjYTgIvv4V14NUmiHlcxz8uPcHm+aFsIXYnIqUnkT1MgE9wYRjOxXIp3PGIb/E4tCEalnZQ==";
+        version = "8.0.33";
+        hash = "sha512-0QrUFccioBAynJoVdEdv6z+E93ZgzBHe/b405PaVfpiQN5w898T2Y84c82cz8qWa7D6JfZKxYiTE0evLGY90cA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-Dhnb10lL8AdoZF0YY6INxcmZEoAXCr1ZxFq+8EDkLOi/tynEgqi0Yf5dea0Kbf1/nSi4Girr2lgLdA8QWpNhxw==";
+        version = "8.0.33";
+        hash = "sha512-UjdteVj3uSfgmAwojHbbjg3f7w9aQ2droqrRpt87P5mcgb3XRb7hFvz3i4AW8VwxBFfvQD+0a1MCUyfGBl+rwA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-URWPybDs5eFnyMBJjJUXjwd+ZhNNGQCipjC9IlXwfa/omBd3fFNx0N29OhC1MxnhSbZ2IuMFa1cWNeHvr4hIaw==";
+        version = "8.0.33";
+        hash = "sha512-kFaqd3v4Qs9H7TAIkfM3xYhsVCOkr308tKyHwvBZoQzeP0SzmJizvCisgZq/6RLA15sdDE5HBM1KwArdLSfXlw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-musl-x64";
-        version = "8.0.32";
-        hash = "sha512-zCT/t7A1WkDqz3D224RgBtTxvU22TTADlEaakH64QUkwWc5c2FcUYNjs/Ofrmew3JBkb2BLMVxngtg5MNBon5w==";
+        version = "8.0.33";
+        hash = "sha512-75LcUYmFSyIn9NFIx+dbGFlBy9Xj6tIANPaFR5owXqtG7wuvHQihH3twRwR3QyEzyBTGJHaLIRP7doL96AVUYQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "8.0.32";
-        hash = "sha512-/r3i06sUBBNp2YqCFaKMJxmvo+jPbR9l5vi29g4/+0orJKkd1U48Rode6FCUS/bTl1UFvzEm+IBfHR+2rf1Lhg==";
+        version = "8.0.33";
+        hash = "sha512-l8UatlgZ3cJkRYZYmJwTBT7dQ/erf9cbFpry6XP7IXA9+wNmgGhzzNihlUqIxtd2DTSMJj5cyowtW0fwyG6r4Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "8.0.32";
-        hash = "sha512-rAWws/Wja7Sr0IsgLxCf7rol1oJO6IXSefDWV29hwbnI2sL+ILXqlfzFu+1RqnZHQQJyi6xizcUFsr24r31e+Q==";
+        version = "8.0.33";
+        hash = "sha512-8/8jqecDMCHdpxQwL+ibuKXLvqJxhXXH1dez8w5ggnRE7BwyCa8da9nAA3srOs4XnmH2AO2pWhrWfZfyE2V2cQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "8.0.32";
-        hash = "sha512-qAxrAUwnj6yl4g6sYydvPAZqIZmtTFqUYPYd6GYNZL9CbZo+gkY2BDq+3aoPdYxXqPbyiZq6QcW4lQn4oOZdSQ==";
+        version = "8.0.33";
+        hash = "sha512-f9wFtPsE/e9pSpuJh5h7/a4XGK1DqLJxcy9++yIy+qcOcnzl7N6l6oNPIGZmDFcYNK6yxvmLL1lSP6NFA5wv+A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-1FRSlU6W/ff2KowZXYbsT8Vbd2cmAZkpKDvV3uugbdY2MiWITaBG7Ib85je3gLgp6kwCtgwPK+asLv6p6RVhYg==";
+        version = "8.0.33";
+        hash = "sha512-qsXHaUalvn2bjcoIm/ezNJIDurX6qXvRblEdgaM7JRlLXiU1Tz21Aon3VftotZgfHfWcnO4SmCuJpqYoDMqLhw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-SiCXqJnfo2gLyYkeDd5ylcVGfG2g7PPug6jKvmgL7b+OAnsb1h3wPdCwtJlFSK3OBLY36OuWtDT/7GaKCQ/HUg==";
+        version = "8.0.33";
+        hash = "sha512-KdlyOBmTfXo4L8/VkYl82I1CYwrxd1mGFaEmnMHEN1/ycmsA1yQtgJZegipEZIin/32ejuJrg1JdztGWZEr9yA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-ybL2aPz2T04znenc9sTL21VrwEU1BurWUSSuJX6CR6q4qwNlRVqIpRczNz9RNQA/eHmn4nWyW7d7gUFWWi0OwQ==";
+        version = "8.0.33";
+        hash = "sha512-BAc/Uj4W0RrdOR4lzQi9NcbKGnTMlpHfUzEw3HPTV8cO7EKlnCk1A96f6/OxMybilWY/CCpIhhNNZMyk9u5mDQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-ZhOz6LS7ZV1zB58gHy0n9aQpEyYjOOlu8zAI6b1Ey1wmMf+i2l0ukKiysppYylH8wQHsyHOr6u9BFSREJfbSYw==";
+        version = "8.0.33";
+        hash = "sha512-Mkc4twkBhZEGPUMsTaGzbw36gnbA2iWLoqTQy0vtUH7v3DuKaPbyrbgoJhhgRmQGd93yKaUDBav+gO0L3DkOGA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-arm64";
-        version = "8.0.32";
-        hash = "sha512-EBN09fgn6z7jvc4jyBXNQ2Bl19+L6kD9TgBETqDOai7sxxhgUPlU2St4i1KThMDWNpsWM5yi4IdGnKN4zyIdsA==";
+        version = "8.0.33";
+        hash = "sha512-YjGI4+E5mOyNzuBTyohGEoRHnaCT1qKLuGEpgM7XFa5167ggolrhph0UIjj90YJHx7Kpy4c01hnofZQQNxqK/w==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "8.0.32";
-        hash = "sha512-2xGAKEi5per7PC5CptHH/ZVNckI5gWHeKcYt2XPfHM6PKwWAt1wq3ouKhFMS1njkzCvfRYmMMkQqQoIVR7jpMA==";
+        version = "8.0.33";
+        hash = "sha512-CQi6LfZtySQ4dE3t0kTwfSbF9hUvtPmUKeSDZTe8mCGuaaFai/Xy6xfniDDvGWpw0gWOJ60dnNqCaPtNdr3TRw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "8.0.32";
-        hash = "sha512-Q8EOTBisV5NyWFwIdAtYFmoZJV3hm3J1KC1i3vum7h47cw8plXVP0FJ86Bz7oXhQYbb2t0ATXTfBKgUAsnpZHw==";
+        version = "8.0.33";
+        hash = "sha512-vsQu/xBJdmrel3uJ+v0/CjR4C278BtTtcoy/oZ4SSRVcUpmw0rLiYrJxcZO2mLKJX1JM6nf9e4UZFNTRuFTNAg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "8.0.32";
-        hash = "sha512-pVBz1Ku+ZohMcQYD+E0zgb90gOODhdzWGd9DFTIAOAnGsLYgztjcP9Xks+R5iRCn3Mhfe36FKNao5nhxv46AaA==";
+        version = "8.0.33";
+        hash = "sha512-oM7mEHEMWoEy0nWMWYmziothHbVUM7xy67jZeezrKLpwEI9wwQd6PAorDETVkuvKfJyHBocdew1AQ1MWZm1IRg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-qoynj4GB6I52OHmhj6Kks4JDDne6Ep06Hnf7Ju1Ds5c0Zm0UOoeIV/zQCgry++olcTYNoZ8ZAmuExh5JAuESsQ==";
+        version = "8.0.33";
+        hash = "sha512-Kzu6hr9KnDGhkH3nWDYioyL5pBMHAIVo6V5EcgbFvwXoyrNajnKLbfJBKAIEXapEs32q/33ESh3diBlQ4yPN/w==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-Hbk39s83OqUZ1iGGgOnnzc2ILgTl/zHosgmBHN/uFBFlyS0YytbYYD2FrqB+8qt/1NfEN+Enwt2kGc6AZTzRHA==";
+        version = "8.0.33";
+        hash = "sha512-guK7bbCZ2FISrBXtary2f7sYuyoEUvovUCAHC729Z6HPzzSVrylRETKPyvxkgMV7o+M0QbsACZAsQeMvfidmCw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-Pl+f1RZh2JmpyxeEdXR88luIQLNMz7MK+xZCrr0sAJt6o435oREEqZe3PnMvZGu/K6xi8HElZtpJwTb4sH11dA==";
+        version = "8.0.33";
+        hash = "sha512-TUoO/88EqwNnvv0dKHsMSFxA9QJ9KbzlX2s2AE8IRhorxPMJV9ptZ6n5aKj+osJJ/EeOnIUC0l+bNtpbPoT6Zg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-Svx1qlLntiXHMxne/F44SS6imFYvoNaBaraDcHnUusXsIC2GiGrsA7GMRr4JcL1d97MCNOUNNZ/zsQsODPdIrw==";
+        version = "8.0.33";
+        hash = "sha512-ChsP/ietgybZIdynxLErbMmXrEFoGEivmtRjo470/7YDXv9pmFk1YQv8ZY6+nqJ5OZoAwTo1oN3iyU4d7h4NcA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-x64";
-        version = "8.0.32";
-        hash = "sha512-GWXNHEkt+DAmG+g5JO9YIP/EgRZD2VAjj7cbGLZ/IYro65vGlMQonjNsCrPIYoXkBR9lsNrPuhUIzJEzjtiSdQ==";
+        version = "8.0.33";
+        hash = "sha512-P5D6vbj/covJHTWSgDdnMAtQO50S3+amxmo7DTTHnPqh5/bg/3Wk+9uYhfJtF8L/B1gaNdJYuMpHr8/OewaqCQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "8.0.32";
-        hash = "sha512-ECchTlGknkCWS3o086XJhvZfs4MZxmvrDdgA/ZR0Iu4FE3nDydkrwb/iSIWzSi2Znm+mQ6Lj+qPFof6z1d8rJA==";
+        version = "8.0.33";
+        hash = "sha512-liKdcvHBwYbyZkYoVC+QYouEXLJLGf7RVfn2A41ueS0zEjzBDZwZfE7yWOYgQd53NDpyFyMeILexNyYrscsG3Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "8.0.32";
-        hash = "sha512-r3U13yGQus9mwtForPkQtB5Ya/Xsu5tjeQEfmXKhFr/o/pDRO/OCsO6Ol+19mDlTIJIEesrKZ9BD0EsrY/Ba5w==";
+        version = "8.0.33";
+        hash = "sha512-ALIQQN1oeZQWU9+SHk5Yc9zjcA9KTUTA6OyWMimEim2RWTsoxUk+YFqjbOCUHMHt7I3BXW/g+glsgqWS168JgQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "8.0.32";
-        hash = "sha512-U/ezGVfYQBPeKGS2Xdhiz7cD2e2oiXKE6+tyDoPVc0d5S8ulBdizlD/bAYVtaJs9dV2L623XzJICqI/oJtc5sA==";
+        version = "8.0.33";
+        hash = "sha512-FMVxwioECbe2SHp5DN85EL5HC9e76IRDgKju1IiTw53Of7xGZ3eK8MyHm8qPhICQgbRh+JqPsCPGbaj5Ne9OxQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-0K1QtI1qBPr/GfSfswzwQHayGlOs9WyE9AImnAgUiw4Kl4Nb7Zf2E9mhybjlNp9UR686xrsHJT747PuG6oiDhw==";
+        version = "8.0.33";
+        hash = "sha512-s4a1ky+NnNCEO1v8MBkMhgNwA8B4cY9bbq8lik+q4waQgHJ++0L55IbA7mSfWETdQVBrHgRkKOnDUpRxGMAigQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-AcglPcDyXX7fOTPSVuWmEOR7BfML+kEt6X2aIjPTZu5lG4nNTyGfH87nGVB1dSBH3ODoXUyMFKbxoimzjE+NkA==";
+        version = "8.0.33";
+        hash = "sha512-6Nef1OEW1Lw1n+s2rJs28QcFDhehB86vIvEnGuCaWW8aY1pRUVZHxNlNS4jTurVxvmGGcAzX2utgJ+F3bHE9OA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-fc0qOLLJ/4n8cs3Su4HBvS2WYejxX2R8onc35MGQA7Xzm20C3z7D5CcbFjJoIetbOg5yBNUmwXAzGjAiyN/56g==";
+        version = "8.0.33";
+        hash = "sha512-Oys5oTuuL9jdbL1ijzaOFwjoEOjIoUxOUBoy7df9EURutdjfjH4L0325HN8dyfzh9YxE/9SerDQeSLv2+gaQaA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-agCAxhOz24UzQKCaRd0lV/xdiSWd3lv+XyIuFjyaH5p+3NgBVz1EnXJ2hWEWmIMVxtZZM9Khztc9P7Ljskttdw==";
+        version = "8.0.33";
+        hash = "sha512-qx3JWKzkKTg7M12V7wZ33XFBC4WNEFD83UQlaWRLvjzR93JFtTGXMm4DG3fLKka8Oo5SsVZ22VQLYMjNIyE9lQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "8.0.32";
-        hash = "sha512-QIxokL8SmD8XwiTliivYnr6nEDynDw2H8U1VPagzLKiEflxQJ+/EMG6eMZOyvxxDPDyZnIncpoDu5S3IlwKAMw==";
+        version = "8.0.33";
+        hash = "sha512-I6kPPL9caRk0HmE7T46DX/kOsUKD9IehbI4v1EPtH+0H6Al9Rjld68Qz85fXlGUcQlGoOIl/MkmIxsd4FjGUBg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "8.0.32";
-        hash = "sha512-iCyhiBgeaTYZvkzN1r8VWKq4GQShsTRy0Hq3FWOtfqKiKj+JMPn0cWaZs2Kw6Cmi6irSs+1m8DgUIkGX+Giq1A==";
+        version = "8.0.33";
+        hash = "sha512-bYAkgv8g2GYhHg2u1GP1t2bFix6iDccWH/twjmjh89Bl+4auwlEhuzx9CFP3ae5EFhAsC7GXclZSuUUrom1/gQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "8.0.32";
-        hash = "sha512-I7aVEenFvsRc2xeTBu3iyy2SG9PmA+XQjIXt3SrdL+G+QP7dt/QJlTnqW13kMSSLPv8q/h+cxaGIEHP6ExUwDg==";
+        version = "8.0.33";
+        hash = "sha512-sK+4Xj/iglM4b1QnXeOzdJlQ3pFNKRJntXfzbryAGcAIzrL4BTicSV9m7C/iPvx+tHOPJzMGsafj1e1q5pfuIA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-hN2DaYiKH3O3/iyT0AU4nmcrk3xH5HvMj0X9LdFZ7Y76DJu4cZ0Fh2YyfvJb7/odHmzh9TMuzH/42Ion81zUag==";
+        version = "8.0.33";
+        hash = "sha512-2qbTZeNSzhAd1ZLKf+2uvgDHeMUQtwCr3CE/0e/jRntFboFnqJC+TroW4qyAHBD4fbcovbtyQb1UU3j1SVy0ig==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-7YIJW0O/mXocqkiCydjmjmrJH6uzJS5cpCkb3hpGNvUj2iQSGaJ+6zTWrAkQ8/30R0XVjfeXnaix/hFAE5d/pA==";
+        version = "8.0.33";
+        hash = "sha512-lauK9wpQzwgl+Jtiqf89St0raLidfDlso898DxtG/y/xFzDBent7Ej3lwCe4HMot9nh/YxfvBfrjOXdeM2aqlg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-Qcd7ftHYuv4qlNCB5MBX9lhyv8mcZhK5A6bdsf+UQvMKLrCZwKA6j4kOQqzPhCaSvfzL0AmJ2a/lZO2lI30G3Q==";
+        version = "8.0.33";
+        hash = "sha512-ZCNOE517K4hgyII6kyD5ei5F+xQ0NNXoptcXxDivhgG/xlcEqjG8gMi7FVe+CtWKiYxvk24kqsAk6VswioNXwA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-8MVP+snATONyVfpZrCe0LuB49dmO3jgLnyRnE+1jQ1zg3eO+PY9Yz1+1K+u584kL90EOeEt7n0cxG4je9fNFWg==";
+        version = "8.0.33";
+        hash = "sha512-yk89lnQMbMLp/Bp3gb9gTKCNbY0g+UgRE+PfMb4If3DUL0wLk06IhmM/cAhi4+16XSZizDD97V2xlkGE4HNQog==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x64";
-        version = "8.0.32";
-        hash = "sha512-B0EdUNiPJVhBfcbB5kiKsSdLuzSWDSeVjeFXn4JiF/ngTIq+Pzk2qgNdx0fUDKeKWO/CAON9S1GUgbGMH9/wzw==";
+        version = "8.0.33";
+        hash = "sha512-RUluuM9fngnWubav493gyFgE2wd/Ll7yeR+KPcD2khNKKWmtuziFziZDRLhVFHxAzi12swp8HOEzcUyyd5IOBA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "8.0.32";
-        hash = "sha512-A8nxkj9GwmSjqhtv358ny7ZKB3IiAEY0l3Q79KyTgCzVwep43IqAb88BBGIc6zhKV5qIoHd2GftY/lMQwXS6qQ==";
+        version = "8.0.33";
+        hash = "sha512-Taj85j+4gWH0ol/8WkGMSpeVKdrAak9eAJ/FvydOMCKQZDz1/sl2MLVRF5UDpmYzEjPPVsC9jVxKzeHMO8A+AA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "8.0.32";
-        hash = "sha512-bZuHLUf3Qo/M+Yhd0WsMH48aKD9z1yDXNOlXKK+AYSbcuZ9Wv2SawqHXHMi0gLZGVJrlQn1FDGwpjs5pkqxF7w==";
+        version = "8.0.33";
+        hash = "sha512-ca3vf+5DFHpaF92FJygSqzAYOFxMmnrSoKjxlNVjObJ49pK3vHeHpmtF+eVkjooyqMvkw9k1V/mYdhrv3cc1eQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "8.0.32";
-        hash = "sha512-EZwRJznAVYjr2EzsjSPFo3LtIJnPkD4JSwCRkugitcMpSMAl9JVXPT5Rq2qX3bPP+Cz/a6UoLx2FVie6ptNzzA==";
+        version = "8.0.33";
+        hash = "sha512-ESi5PadJnihcUI4Ibm5mD50OtZHiXg3aKuSeH8oA3zGZl6QOnO64SCLloqbd2HOmcZ/emNhwTAFs7Ale2fjYOw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.32";
-        hash = "sha512-NcejywICODWcg4I3DhEYnpmx41ltm014rNRkxwA3QLaMS/UD3NYV23lxpg9bZSpp9ryugsAhpcW/146dFyRMJQ==";
+        version = "8.0.33";
+        hash = "sha512-rzqPO7S4yijjfDOJ1ZzBXOrKz6wmm+HwoqSwbXHd8aYonNdofyrwNOwOVmYdYv7+4QfFHvJhnsCVoFASBn5xaA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHost";
-        version = "8.0.32";
-        hash = "sha512-1Dlaw0JjbBUWI5dGPLsJsIOtwaA5mEzCxyeFu+4KLX3vP1WDoxHCdsNFcn7OtLBnP740JDfCGY3kKlsm3IGsCw==";
+        version = "8.0.33";
+        hash = "sha512-Ak1me1CRkAsXfrhmsAykV/FPa/Vg4dLs9xthOF/3469yMOGAWqno8UTAwriRc52AeM3ySSsQiAabkoZE+5JEuA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.32";
-        hash = "sha512-laqD6Dqlg94QpEugHF8D2DOD+DcytwQLQ/sW8iXp0CRDsVSiOuzgL/yCZqaOXtCb/bndMVKcXG3ncmVPOdNrNg==";
+        version = "8.0.33";
+        hash = "sha512-HtFklIJLckP8yj2h/1dcqFtZa+7Uo1/5kBvFu/OtlyKIddRVCsLgFlDffy7GZWR60S4THTrEUokENYyzGzpK9g==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.32";
-        hash = "sha512-XkFTOC2rqh9ATaWBiE69lsFqrx0dYeh54t6RKa+BAjTKbDZBO/grwVMAYXSbKcxm6SrwbPIuhisb3Bj6UdisqA==";
+        version = "8.0.33";
+        hash = "sha512-LbwKBHMLzk41e97d7sVc94TKcWmlN2+QTpUFrP7pu5ifu03cwvBnlIdY27bYkzoD7rum/8w2+m6LkTMvi6HY/w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x86";
-        version = "8.0.32";
-        hash = "sha512-k94MjLyfkDlfSuDtvZFEK6tnBUtGsTgsBX1QL7wtJxs1ONBku+RzdDnVSyNM7md0srRUxLD45J7cAfotkJkawg==";
+        version = "8.0.33";
+        hash = "sha512-8QJQyRVh5RADfTIjZKsuEv1mrO0UKjRc41X9z7jXcmuMDeRwOhkqPo1wGXfHwFxdyt+ADcz/36s5OU2qHRoUKw==";
       })
     ];
   };
 
 in
 rec {
-  release_8_0 = "8.0.32";
+  release_8_0 = "8.0.33";
 
   aspnetcore_8_0 = buildAspNetCore {
-    version = "8.0.32";
+    version = "8.0.33";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-arm.tar.gz";
-        hash = "sha512-h6cXHEOMJLgRh/9Rg2sfOuFarSZdCm04Qi6f9fF2YqgbXqrahTiy1hjzAwn0e1B5PKcsQverBnTuDKe9WLVy4w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-arm.tar.gz";
+        hash = "sha512-9y3Ms8EekCfJOKWBy94H2fVjDDib4wpQ+rN0ErZzjMf8ZxFfluFtObgG+Ll74YLHVxzw/52lMHe2s54qPp4TNQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-arm64.tar.gz";
-        hash = "sha512-j3aQAtcsMgpFZDjEUkm3wCeCjWCXOK7DqnRtTMluvnDtPXH6S4j320vOn1/ORCFdMWKVq8LZqorh4BI1PbKaQg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-arm64.tar.gz";
+        hash = "sha512-050baS950ams36ITg4Ju6dH2BvJGk6T/5JWhCZa8vU8zfQklRNpI3lpU6ubl7kdb0SqzbgRRbpGl1kCSEqiSWw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-x64.tar.gz";
-        hash = "sha512-bb3P3kmzHn+B2/COGfTwXesvAQd5dDBrgHFGfeDQQAzXCc2DGtl4F/jf1P7ci3ZRIZSxI9E8/EkYzG9rbxVLhw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-x64.tar.gz";
+        hash = "sha512-CON8bNCe3eYBcPP2VTHxtohhD2kvneYhJeL3IXv/oqwTDJ1rSYAyZqwtSRapGid+CVwia4Po6lZdfeQBRCKqbQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-arm.tar.gz";
-        hash = "sha512-2oVsO3cwlkK4LjmHduO2PCGq15Y5jkWKi8ePxxNBLtDH3h6T5MIxnR9Hq21AwBBRiHprCQ3o8UOV0qR9sjDoSw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-arm.tar.gz";
+        hash = "sha512-cxHIlv0eq9I5HOsO3b9HEWngdclvjCS/8Nq7XPjdvrqkg3gytTRKufuxqxBIUqUXf8khGnfbAT3oKnEUsKMdrA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-arm64.tar.gz";
-        hash = "sha512-uqXvjfgE0751c8Boc0HpDCjrnz2rFFrADSnXWFsMq/NfQbUaY+XuejmDuveFKdnuTOzDjhZyL44w8NGGC2SzKQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-arm64.tar.gz";
+        hash = "sha512-a4WytwoKXNDeoTnOeyHJnwjEb8fzI/fCDpj9kjVFxRpT3r0ScpGtRxUviqjfXZWurXwe0XGaxwpSIIaHMwT7WA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-x64.tar.gz";
-        hash = "sha512-75GPwVbujoOU6TSzGlUUgDzGu42j9bOrBWuGMpFdRIFwI06gdNP8bJzmTCEjQRAPgwdVUfRPnDUKkTs59caqzA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-linux-musl-x64.tar.gz";
+        hash = "sha512-tklrrymhnoV2KZ/m4oiOuUBoV7f1JpdBJDXGMHcak9CHHnbjHFanSqjdcoyAR6cihhvvsYMH/kT9v1mh3tPkzg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-osx-arm64.tar.gz";
-        hash = "sha512-PMDTL4k+yx91ZA4auRlphMnt/jYbuLrPDPEHclWykpz3IbfMSemk+ZPgnbntb2NkdiBWbsb4CbkJoQh/3XC4tg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-arm64.tar.gz";
+        hash = "sha512-VNe9dIfXdV4FuRVgSGZIiC+JzVfSvBb+wd0mkWICsBUoWh9M/TDyxH/xTRoTa4KupUt1djD6CMJUCM1S0sstbQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-osx-x64.tar.gz";
-        hash = "sha512-7ctc954Wpj1sHm9YtfGe5DSibowbSr2vxA/18M9oKo7nr5XCNXA7AZWawsFsO9l75s4qm2/LPGKHdIoPCOANGw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.33/aspnetcore-runtime-8.0.33-osx-x64.tar.gz";
+        hash = "sha512-g6KfQsKXWVkjyw50aR1l0HVKKD6U3GFquLkglCP1Wb40L8U5TnqFbVEmcMYcag2S94IDVZ4Efdh8S6eH5X1WIw==";
       };
     };
   };
 
   runtime_8_0 = buildNetRuntime {
-    version = "8.0.32";
+    version = "8.0.33";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-arm.tar.gz";
-        hash = "sha512-G+AxJBZKW7PqepPVaKMN7ZqpMUPa1GKSPbkR809O69vO2vC1Ot/yajXadpSYRwVnN5hcB8lbRjrJlpxDOUeDGw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-arm.tar.gz";
+        hash = "sha512-gqj3jDCPyjH2Uh1HJk0IMUQ+G3SoGqLRzSOu4RJXgNfNIsRG+3tYGTS/XqmJ5Qw8TIW1Jwk3LeiZJEOJBiaxKQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-arm64.tar.gz";
-        hash = "sha512-I0Ny1a+XPiOViyCe7MvuNfQgmvmLfsyT8WSIhp7vBymqODzuXGzCPdg2y96ICQ7F3wwxfTnT4X4JBRQDOS6pzQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-arm64.tar.gz";
+        hash = "sha512-qbol6ucvmOJSM64gLW5PtmY7LI2iO82deXyJ6LHQH1HekPGZTccQGl/vVttAHAWvGExeJRqbzlcK3wRMTjrlqQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-x64.tar.gz";
-        hash = "sha512-Y5oX2E5NUv7NYsfU5SjnvArjyYYN4lMMtBou5xlraeoYJx2HlYSRgHQncOJbT5E98pKlojb6GXz1080OxbpmXw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-x64.tar.gz";
+        hash = "sha512-sxQDnTN6jFxL5qb5lxKiYYy+teGrfKx6XBy/HJe9NV9dEWuZMqjPxgSseEn3RjiJbroFNIksZRgxGQiroptPew==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-arm.tar.gz";
-        hash = "sha512-z9wXFSsoe3FsV5YQFmEiSUBrg250N5uSFOi7eXo0nuh9HaPPLqxhXgcYmA5usH/Bi2rYg8/5VuSvmpQf987hhA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-arm.tar.gz";
+        hash = "sha512-NsXfcryDgyfKXM2Hg7R7nZ48fVyUi7riDKT5oBBhgSLQ3imbahPP38Aslnw8HqTf8caSeZu614PRgWqCyb+Nng==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-arm64.tar.gz";
-        hash = "sha512-nSmpePwoLUSFFWVvjXr/pXanpDCB/XbxpZ6ERYQ+2aReJYuu7CqPVe0Rt7rTxt3J/uMKDpmla71R1VXRWwuwMQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-arm64.tar.gz";
+        hash = "sha512-ShnzRNFHgE1iYdZ89ITCFN/fRw/5CXUiuHqPaEsVk/u9PH7kmJk20NjWK0DeuNU3EPlG1Uo0MO1yG+WS+kU8pA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-x64.tar.gz";
-        hash = "sha512-5ERMgsTrShvmO7rkjjQPLYB631Jf9E4S7pyaVD7ac+PIKYkFbF4ABS2hHsNzzeIDVdwcSi81hhWT6+kDTWmtlQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-linux-musl-x64.tar.gz";
+        hash = "sha512-cNik8SaldFkQK4NyM+A+aONF79rVuOWjf/UAsOXs/PpJ1GXIkKTZdMp99+DTC9Dt4ZdsIe3iOc5wSwxsjZMcRg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-osx-arm64.tar.gz";
-        hash = "sha512-mCiI6CireBX7FNH6vhvYIwZy3UJJkj5pujW+fFJy38QafXmBx7sSYLbjhY1IYUzyu2XJtL1dA9s8hfsg6JMKNA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-arm64.tar.gz";
+        hash = "sha512-C+N7ZOofSWUbuqPdCOiUdpGc65i9aznSiINDnBbB2cvMz1zwH2fJEwlenyMjXcYhElpVGm5za+Tr3b8GDrgnWA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-osx-x64.tar.gz";
-        hash = "sha512-9sT7SAweP4f2AuIZ8j9eE4NOW2ovanKnWm6LGyI52lSsxXqOhaFcpPif0EKsdg899YVRcpA51PtfynbjqaTNTA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.33/dotnet-runtime-8.0.33-osx-x64.tar.gz";
+        hash = "sha512-uhd8Z4/OdC+ZH8XphbfiafqiMeRNNWIr4TgAy4scdX/9uD5uEIF8s8SLZPunOjAcLUG5HOf2BE4fZ582oOo7Sw==";
       };
     };
   };
 
   sdk_8_0_4xx = buildNetSdk {
-    version = "8.0.426";
+    version = "8.0.427";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-arm.tar.gz";
-        hash = "sha512-0kjt0UM1K0EmA5zm11oI9BMWsPhv45epEOO/qvs/B7Fg4mYYCwbDudkwSMP4vItjp8pkSmOP99RykrWat1TbxQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-arm.tar.gz";
+        hash = "sha512-MO0lz2Zuq6tRVWSqqNnOxf5TRfQlKFBuEyXEIKMwZ2KfQ5wCHAMcrlZ9govhxbhDK1hnv4RpNXXm9u3bQQRizw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-arm64.tar.gz";
-        hash = "sha512-iklpRQG7Z/Nb4NNF/sTsZgt+MR5tMc3kjiaZzJTL2QHXHcWu9hpCvDWIPgF1iDzCWZ9/b/SvNSU4G317g0K+9Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-arm64.tar.gz";
+        hash = "sha512-K4Ud4I6Ukis4LR0nVN8RLNFn9um289FdLP4UP97R1bBdaxlrVFlB0iyX22K7Qm1xpP5uExqS5ILG6hpzN//tqw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-x64.tar.gz";
-        hash = "sha512-gUHQG9xT9gSu07tmG2BHB6ZCCfipR82Bv5W09RiVFZPXeGQGkZH1TqXoQ2KkCdprD2kHS/iTsoPX4M+T4r8gqA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-x64.tar.gz";
+        hash = "sha512-hXJWkvRl9QJLm0KhWaKdn3PoxXrZ6L/h5wKKUF0YAx1okx6Ko/neRBRbCBcN3ol8injhqhjUIZaYtoka9wldOQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-arm.tar.gz";
-        hash = "sha512-4greq3ltTyVxYh1fqLOru3l05ZhOC7m3vVFYeuzcGVaZKWys7G8/XXQpta4kMDEOiUKPji63Np0cnk1xlEevyg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-arm.tar.gz";
+        hash = "sha512-VbDkfaXd3uDyxK3EOmGf5DmEzlA5iu+7bYXSZXzYPZfe+nbqsXQtJGyVrbbZBF5MODG8tQZNOI6M3Ss44LQtCA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-arm64.tar.gz";
-        hash = "sha512-SMznvfKHHWme1v8Hhfn5Fq95aZTRI+o9LAztkHnm79c7KHYO1u/+X2MJTSadECb+jv+wXMPprbPKkp4FR/QWWg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-arm64.tar.gz";
+        hash = "sha512-+52MlbOEt9mHHFReDRgrcYB7DwyxesgidiK3BwPqdLjeo/qmm762zFCg2auV/LIeh17mZuTirk93i02mQ5lRoA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-x64.tar.gz";
-        hash = "sha512-0M9eIyVSF1BSfjTCSmtPwIYDb3ZsR7pPVfRHgoeaQHt0gUMgG2BrcHegmKMXWkPIkZP5SO5YsGGijqqkur/pVg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-linux-musl-x64.tar.gz";
+        hash = "sha512-N6ZAknVoVgk1bAT9eFrFofsvm/YVt6vF+OQPwrQAHznRMenBwwc7qLS2kyM+v9TDaoJ4X4hjfzilj77qZWNHcA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-osx-arm64.tar.gz";
-        hash = "sha512-F81AjJLrbO7cBtQfpybHg7m+Agxq5fNiStOgssJqeKp9CfODOAAxY6crsU1DdzHev1M8BFGlxqBd47HjejqlCg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-osx-arm64.tar.gz";
+        hash = "sha512-eXhrk/JJ0jOxXx1jONR5i9ccgUPyZ8XoTedsnrihBUkg5W6lR4973ft0uVHMWKrKEfvXgM8TQ1C3y3zctCqMjA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-osx-x64.tar.gz";
-        hash = "sha512-RPU1bNjJapN1QFR99rcZlWNq/jWCe8OAR4VDzHt7PKCJZ5877gSY2z9jmb2e5rWCnztFK8/IXTyJlxRxLqPF4w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.427/dotnet-sdk-8.0.427-osx-x64.tar.gz";
+        hash = "sha512-psbQo3CLFeIChfT2Yhlbb9J2498vyRwKOPMGgf+KI9XjIq2oqS6bQQNDRJ6rY10BswpPVa7vb4hGUaVZzOB3Bw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -743,39 +743,39 @@ rec {
   };
 
   sdk_8_0_1xx = buildNetSdk {
-    version = "8.0.132";
+    version = "8.0.133";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-arm.tar.gz";
-        hash = "sha512-ad8pwv7sXEN7jyr/SAaVZ0hpc1QYv6avShSf1tnhp4TXAJC7m9/odvwHzwULmEU51tHFi04uwmpEyrceTWLiXw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-arm.tar.gz";
+        hash = "sha512-GsePE3w7aXxpg/QuYUrDZXiWOE3FDztLNmHYqw5QUzIQaacK797tydSEtCdFcF11quWkLLPtdoPQ+hz18QpQYg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-arm64.tar.gz";
-        hash = "sha512-L9Y6ruHY0lc90zCT87JQugZBcjf19uq1vtld41WTgF2yD/upCXC766qutc4wpv+vT1ZA8JEYZe4lYigwxX4idA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-arm64.tar.gz";
+        hash = "sha512-R5zeAooOsBegoUI5AUdt9OnUPJEvA8EDi4lPpMdT2ybXhH18zrsDh/SupiU07/kp96CwVbDtPbCrznCskWJXRg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-x64.tar.gz";
-        hash = "sha512-B8AH/ojASi6DMKl8Mt5aG7v6txndb64p0iXhpfDLs/oKnAuZh6S3HGmGhs+p520BsPTYSmfggpDYYAOX9s7z2Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-x64.tar.gz";
+        hash = "sha512-Wio0w4jxf/s8Gt/sETQoxwFSdJwjwDB6tl0vF+61YSXw9KL/K7ZsmwRaHUJB6ieSbiI9aZC2zX6imzzt4gtqfA==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-arm.tar.gz";
-        hash = "sha512-mz4MsmcVXYH5UNeLttYNfH0XmZfZQdgHYkhrXRmDlVNBUXBTtlnWTNy54GCGDuiAblwYdl9qP6yGma+D7iE13Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-arm.tar.gz";
+        hash = "sha512-yo8iyH+B7pp+94BQEZgkNd66hucQw9vnxX7jevNueXyWSAuxjMt+HFeOwREyQQRhUHwSSRm1WxJRQK/YfXHHmA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-arm64.tar.gz";
-        hash = "sha512-CvV4zb8yWMNr7jW4q/T2LUU4Dhmddr9cl5EO3ZL9Bz84Ov1C35EV9opFY+HiagsK4jmNrhwcx6FfvZJ+JC4TDg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-arm64.tar.gz";
+        hash = "sha512-ZL2Eq/G68fJPCh1BLA9h46xgtO7cUxLoYwzBgiyD0sHBGkCwBt78mtnUwiorObRXtRMupY+4Qtnd5pGIdvBMxw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-x64.tar.gz";
-        hash = "sha512-0gHSPQaMXDIMMSDAd0OLVwCuEQLghyCc7oyvNwg2cJ6r06gNEYS90TSwQXXfOq0SM8eVbme8xF/GRPx6z5Xbdw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-linux-musl-x64.tar.gz";
+        hash = "sha512-ioJYMqLauIi5T3zAWVmZg4XvjuJE3vNijP9i/u5JkCukus0NfCKQY85sZMFq+b/R3PKfem/XspsYKEpU+sJ3RA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-osx-arm64.tar.gz";
-        hash = "sha512-ab55ujK3Gl57Uf3jBSAX38uK2fOhXaUWII0fpVMM5WOK2ieqHHJEL5f3D4fkhxNuCZOyKTK3wA7j9xA9OMAs3Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-arm64.tar.gz";
+        hash = "sha512-IXGE/jtLZ80mToi3VgTx90OdVlSc4drXpY18TH1JEGrQ67gqCMIJRZwQg6eq/RADbjRO2nto6THnQLUyRXDMSA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-osx-x64.tar.gz";
-        hash = "sha512-szziOF8yUvE89N0XepJGYxocCYR1h709xUo227W5RQigmhZ4BDKJUnw7AhK/Rs4le8mGhYiRzEuO3pxFEvQ+DQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.133/dotnet-sdk-8.0.133-osx-x64.tar.gz";
+        hash = "sha512-9b6PR0AZjDBLGZni3frlsFz0GBkIHTIvNgx0S0mK9j9qDhIdgwmIlbmQAPIxLmklsQFbL9ppVtJsQzQakJ6nEQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
