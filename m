From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] dotnet-sdk_11: 11.0.100-rc.3.26522.148 -> 11.0.100
Date: Thu, 19 Nov 2026 18:17:18 +0000
Message-ID: <590548.patch.1cadc5414f44@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548/commits/1cadc5414f4467c58af256f76f3c257637484207
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd5eac284da32fabc04e4865fd6c753c32fb2460)
---
 .../compilers/dotnet/11.0/bootstrap-sdk.nix   | 158 +++---
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 462 +++++++++---------
 4 files changed, 320 insertions(+), 320 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
index f64944cc26ee..12002f7e2559 100644
--- a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
@@ -5,14 +5,14 @@
   fetchNupkg,
 }:
 
-# v11.0 (go-live)
+# v11.0 (active)
 
 let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-IhkhoUu9QFuaPvj+xouXXOInU1bazgYuwjYRHOdvvgvS7FpHT12G2BU8XhhaiUPqEZ1FdGI/D40mJyK1CvaNOQ==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-C33EHQmEOKqMVN2XjbYvnOP3Es6J1bORvWJizO/qBZvryXrQS0ireuHS8P2rxkqGlLsvzZTLWrtXtIYraNem4Q==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-b1vOv5csjimGfY/RYcG3//FM1jaInyL+A65U1/p3qfG5L1LxNOj31Q6EmHEO/9HRCUqa2SCwoC+ZuMckqvv73Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-JzEZRNFdYLktEHRK3ypD2kMavoGQ3bZMHbYr6GOMuX9Gg0GyzA4c/3gfpBIybGdEaJ23TPeeVJnCYCsBGky8Aw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-CKnX5v6X2nNOczIX7EazAeLxPXddmjKESvHfUIGowbz1crb1sgzEA/Jsm0T8Sv7ZfyCHc5OSFb9j9Ff5R/XUtw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-sVCmZSwotXZh06ozP9Xh/Ym/FjllHp477xQhEGxe7EKGIC51h9sSpa7iwLao7NMl2VXwgUOOEHJaEUFGc9exdQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-9JRF6LpBIC3eK1JiNjnPHGxjZNEvHI/Pc3YeP1VxBntFFuaXLuc5xxn5b6Uq5cvUsZe0vmG3rPQ9hdRb/DzOgg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-2exS2FHyzP4/98aZUGtLOnYTiSqpNlkNG+hYpA6k7UhM1SLN99xfmdTxG1coRI//8xflo3/FLHWwpB9QaqryKQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-emPGSJ71cJopLbkc956vyI19qDikp6Rob3WVJSBz/JBoYnDBd4KFFwKFw7yOCzQdgJ52bz5apYpOrdf0ZupTcA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-hTMpYTm3X/Idl8bFlFDKRooegyhzCqNPLkYbn4Tq99s96eUoWtb9i+OzlajfniREfdYFICNRLgmulyjSP/bXFQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ad0TOIiCRRK/9ZIphF8G3XgkjOVOgvLfLLWjDzYC9QSstZ3q5mxf3ihU8mpZ5gqYFGesDhdJNBxaAkbV/2MnbA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-lQDa/N2n9fET92E6GZTep4l87dfPOk+Ym84E8HJ8uUbjA9o0DB0I7SUVTSy9gfANjkWXRr6M9MeLoKOPCw+OIg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-jj0w0Xo9tCKeTdi585NCmPrM1BDtMMreZDkoqhpBDuQlzBHKi/le1LWXQaxR2s/hB4VqeEtvEi43RYMer80OUA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-82eThvZUoCPW5yGmdbGkkrp8IxTnrIf9eQ+srpSkSw+Ttc7K7QLrsXTY3+4cUtB+l019kT+YFmWSwRGvlsGm+Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-2BTpGbhwGYsRHcWdxMX2tK3DdJKRrTas3A8ItS/iX1stHO4FEHvA0+tpi9UwKIvIQDyW+/9ZnjhWYifLexjPvA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-xw0IF0lxMB9O0Mo0GW3dq/AR98L6fVkzah6cGZ7U4X5EskAXwktjp/6P8x7I9CdrGHbR65BGlxZItUgT2W2h5w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-Ri6KqeDkRtfS1eMTwsBhX0DsZwxsCKZqoNTU+LOvcnytQAy6MIq38KdPqry0HMOt3DWZs3FkU1eM2QB709snYg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-R+QLUJqwo7idy5D0NAoP9uRfPWtEsELbbKCHLfmjVnoDyD2uOAP3J9X9ygVTGzulvXtxn7Gl2t6vd0pF60NMMQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-2TvIoFSDGvqsiZjCUxchJxjeFrqaEPSCCEamG0d2rM8BhttKs0XM4bWfrEVh9SA5eD+WZICtu0cN93FdRDZj/A==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-sVWv6e4um0YuMxn5Ow9ipuycsdpYQJlvzqg6FtOMrp44YjOku02WRdPEBuOno/ovhCeb+zpIdx22OATrDfJmnw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-4+g4c8DDL5aPB5kxDL6pfKul0n9z9d3MyVqkdH7mN1Xyjv6iObWvJiyRTz9Oa9MsQmiYqFlpqYd8H0DdDDp9OA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/toWQyGPT2fTjCb70+CBY7yLHm49EPWh0qJ4/OFjEpR9AD/g2dUZOsQwHXoJlNVNwOpJ2Jwg9xt7ut5ugOjOWw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-op4HWONH32dtqSm9IbfC6wIGb0u9mFlr0qaRLsv81iptCiDoaJn73YY+LD9ntCidBgfX9jy/CNbXi3rBBaA+WQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-D6OPYnNLu/33XS7gbXSVRQP57r4BaZ095C9FSABEhIitT04Pg3i/y9jO8KkGBd/doqfuWxUVqIygq7x40nOwfw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ZmwA1ignNmB4a0uG2wL6W02iFkAtaI6lNQDtC3q1m08gFJA2ddDWeHk/ARg6BQ8I89V8Ih+TEZabZKNb/VGNLQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-9GYuRIHvgOLeVzDihNGmTcVFc1BhQJyowM6Oju6AiE38VeJIdzl7GU7ezcTZlVvh2wJTN21jJgEaYjaezSqBng==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-wpZmNTHCde6fK4SCNzKfC178z8a4lCbZbg0eA+nFcCSy0zjwBhCog9K/QNDcJfkn/yLiQG4A8YoAtvlGyRGk8g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-kSjWH5TR6G9p7bMO6x2R1UAr3f7HfCQNPzpU1ZnVL72BSGPNNx5Y0Mo1UEvpDMZ3cRJ3N4dGorUW9WlTagf27A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-FHJupsn9O7/QvcIXhEXnsTK/oiVgyt3AdUw+0h+H2pnpwMs1C45tDxrI2WGBb3MzEt4SJGnyhK0EnHR7xm09HA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-uxnybuCZHvFKHLk9uDLJy5JJpCr4ulXmRG7slb8P018ULssaiwc5ZQQbcOp1ETwIuIp92qqXi2tnIaViSzLfLA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ueMFk/5+v1yOGqCDJvyJwZTju7zvYYEhT2e8LejjSByIq4lYbImlMLn3CbJLiKTAuXMXvP7PsdCidP3r8fE1Lg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-LQYvg0IZ90i3Mxzkkm9YZO/iUVu6IYs4aaXMz6TddIAtOEWE1Nj/w7+yIVrsRjR9mS/4EoHEva+KE021V7ASbw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-xySNWQKhoB8O/2qMtE727wTqkYVzNNUpHhPRNsmqYhCT8GWPalM+aczF7EzstrlFynkYImIiv0+JsSH1LKyFZQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-yLqI19MBlNRmSyBbSXVJTvLpzIoEj/mm2OlteqxjCjfsQXjiZp/pFm6/Sta+2OAq1xGmfGd0Vw/NN4qiZVlPnQ==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-yBOMiAOwHclMXFUJVru9XZoRstBoPsm6D+Dza+xAGJYbv2aAdbwVVOdYn3ivESCf8ZtoxDTRpBo9rM1LMKQsGw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-2hsEUJ4MQt4ufogSq7iLu9gm5SvehdTGlW3oDuYSXj/1hCGXxsqonRBs9kzHq4JNIYTl0eXYwo1N0pjrLehlIg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ioxs7p+Y00LNYHh7cR003eLfqbnMcUCccor5IeaJ6d7oNBrJu5pcQZRakvOVwis1MuX3FqXu+cMdLEMNj6EIPg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-uTSLzhuvhWslzfmO6uSUNDCDKGLVCfbFJbh7TygL+4T5x6askggK6DFLZCUzdAKqtOL4v4jK/3pEauW1vMIezg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-iN0um3Ns8MhhTuOjNA3nhuTK76lsn48p2WZ32n+uxpclxudbqNv6Lnv8FPUw4p0AW/3dAYFiFKTbJuJ9ge206g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/9Ae+bVRuAZYG7q1sqhYBOocbLzJTvieyh1gDUjTAdNYIsJr+MphEszes1aKsVvkMW4jNO3+vGIjkMpbxuLs0Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-HgncrwcE32D5qvru5zbNMhHaVeQXIF6AvNEheh5BAV54htAPyXu2BPvQFm7GcX3BEi1JgXl9vEZTkie9sMixfg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-rWOxzM8IuQmToVJ+8uA7NKyEeNf8rAcgy5auxizgNG++HLkomeJexo/wCBZIgnU9zJZVZy0qVHkE6tmKC1M26Q==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ihFD6fFZ28k7RaklvQWOAsIlSuuxUhY4d70MITdh+adQ6jAlBbhTYD1huLmn6Tbg+zum/tlVi2+MRFsIUPBIyQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-A2mytG36vwyQ1bOCYUIvKZLrcDq1QKUvQcJpDZ7l4Vp3lQBF6kIOlY5N+3n0LsdX/XZfGnvk4RWZ8Brn9UJmZw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-8YDlh3uvkz2aBjFZAqTJeCkBERaDOpy5If2IOIMp+CGPaxQj616ysbEDupCaU6RhaIpQqszZ605G7EeETDtCCw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-IA3i9Hj2x8gKHX8VjzoQa/+65K5KH/EzcZ9Wi9QI+vBJ6pTwq1fLV6+Cj8g/OB7ZBn1zlZRRqSOOLX6xlk2GyQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-1nnTZrfQAhgywbzr5ASt05TAic1s4rgyMhp5mpjPhnCUTVf0yPKzMVNgb/VyT6+vghPkBio2vdhFc7iZCUopWQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-KdeE9r1Z5Ycg5/Jlzk01WmFn19bxi2RCVkay/AkwmcJwcQn+SAT+W5AID3MSj47ufe19KMzoPxWeUMyaZWPDcA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-pOSkrwaTm7uHHSPF8qJliCLg11xUQItxTTZTsk8GXMD4BLLqmtiV+uBMDTqyDAYXJfTv2HJeE3ssunr5mFfg5A==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-lXX3Jk42asq7OI3w2Kmn3bgvHumEdHt+1UCKOunXPnYRlP5iHGkeUHWJSZoFIUCsSrDoxmzFERJZbwQ3Q1U7ag==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-rc.1";
+  release_11_0 = "11.0.0-rc.2";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-rc.1.26425.128";
+    version = "11.0.0-rc.2.26504.105";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-C7Ui3Z0p6vtRuDFQzUFzLsM4Y8iZFobWOO73FDO9lOlvtE7UPsyX5f2Goj0HA/q2f/8RImqpwLYSayDlf9mwBA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-dumAYGoW7cogTNvmgmIgWx5BNI/onZZOqGKj29gtWrAXvbqWvoYlzJG+cfUCvahQ5A29Rv3Y+ND6G/a6GJkRFA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-L4sjKj4F18RLEVruWBXKhbKZKhrHMvVwTtRzOAITYppeddIHmRxYIvTxGGXJS2NY0drDZTb09BIq35MXUhYDag==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-IabiG/64wE0yhKOooRhP9I/k8flcn7MgNrbmErRSnx1d+ndlBlck5dm/BZl531q405M4PPZFe3O80afpG9oqwQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-3r5JdumFia1N4xv9GKde9lkieIPEvXqh86+6eSnPnZNsmwRT5ze1R/lQefk3L2dEzhXHY7P+DjcgevqUhpFv5Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-5S6huMkQOxP+uiX6AWb+H9p5a7c5D3ZLidqaJLobqToam1XpXf6IwDjIP08T/37E4Pyrv3tTbi5JKNMEpyKJfg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-MonPxwAQzl9uOfWDnfvFyTejNPirufY5Xs9fSXaTPTw3F2traZqEhm6Zs9Ne3iLRNYOU9dDpYX1+BpFoiY4tnA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-cHdPFVSLALT9TWfZwF2HClHYVkfBz61KtEELbZ89MdRV2py6QSu38Y38cb18onRHxDYRZV3bIeShPUONhEXK6w==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-rc.1.26425.128";
+    version = "11.0.0-rc.2.26504.105";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-8eYqlLO5qRGDPjXMyOJGADLi3xyTbSJ5ljDjL2EynBsbuQt87d59N/7z1cLR5ZxWI7Kx9u4cEbFcS2jgoFnGpw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-5xy/yQLxZZjZ4cV/XUI5qAPdri0IZ/D59dped1kDiLG7JBTVhuzmUC6Lf9G75iVwwJAXOUjnGj9nfNlwpX+hQw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-z9N+dT2RWDyoumWHjyeJTPTijDkPS9DBe+9msAO2fvB31O0hIsX75ut9L57wajj3pjwtoxHzWRlEbRZj1x/h7A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-WduIE0/dkBL8bEP0AYGJ0z8/88yHFyL4piBddfEU8tn1vHFgU2GIjKD3SRGs4G+X+bQZ7rMW1SC+DCQQMSM5IA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-Zf+rCX1uNigC/h07NAoiFXAzuGNaadp1wqpl+g/KngI8sRfgjUPS+2oP2g9wr+eHQSSb53eP80xPuuW8fJYL4w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-5Qd6lrPk4NlBn1il1ju5bodKFDpzEPbjLP/wNMJHF4uMMjbqpZSY/+3SLz/R4wPRgoCvpj9VGLMOwNhz+0F0uQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-IFg9dzZGQs1xsldeoIcxqlivzztZeaan1uQ0vh3daVZSFEj7JZs1cBVu9vrnksyTX269NdYjmsLjEPsDDqWqWQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-IE3iFZufRFwQwwFQrgompmfvihyyvMl8UvCo+ZDi7fJ9SCngCOFD6xlD1Afthbq7oT3b/FEZqik+O9zpC+hKfg==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-rc.1.26425.128";
+    version = "11.0.100-rc.2.26504.105";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-WePIwZN/EiGfQ3oF/65v661+iBVerIPCvJe9tZCnCSnf3QtYWJjgI804g/9Ehlv7jN6enSZdPk8bpJ23cgyV5w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-LrrqJjuUKK8g+X/YtTeeEkjyFAHoNFtSkDh/9d7tqEZkOU2i+exIBFMFbDB+2KToa/Z1IZ6QSm4dBrFWUlqpWA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-YIUYV3qrnbM9uS69dPD8m/vMez1HNhn0cxrKLtuoCvbFcaONW+aZSGL8Rnn289E9t2dxL8tvcKdoOXShiCSgzA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-VOlGMzkzfO9o9FXpfa2sCp4bSUFqOxVQS1dxRLJK5LTu1Oe6O6xQdlC2Ht9wTpd7RifTgE9MJojMW9abTy7s3Q==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-lptvOKDr6FPdYy3J7wfdBpDMlr/lHWN50J16QF9HFgKrXl4JxQX5N4Nvqe6XF6CAeoyChZnIeGVSj9lSyMaViw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-bnRzWfLXJGKmLwItwtbzc8zfhLO9wR8RCxeXuEatE9M85yvoo+GeUN2z+j7vyMlOZdY8CwPuGH+i3BgynRp92w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-nah3CxK9t4ww5w/p4wqHR6Br6zqO+bTbRSlXcW7v0HRtb8CE5lBrvX6ioeiJ9mYtuFeNt+yrslQodHYC4NB0Gw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-VVKxeHM8BqReKT7iYaMlbc04xaUwKR1Pn3Lj7Kv+DEhMyvKzvA9sexeAQj0z4TTgSLhm4iPbcaetTwx7KpV2EA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index e6bc71d704ab..29a6bec3b85f 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-KvddlAJtHQWsM+0PmPBV3HdgvlCR7y5eOgB/d2J/pNU=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.1.26425.128.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-QF6sx1wHL0JFukkb34DwvbcS/hUlknkCDgJ6Qi+zP8Q="
+  "tarballHash": "sha256-0TOnTWuwt+zNv8lr+BlQdnaRwI+I+eJaN03pKrTTGzQ=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.2.26504.105.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-W9G78r+e910kqBb5duvvy/ekbB2t41nDsBhvLTmT5Sc="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index a8a12095d882..e716e9036906 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-rc.3",
+  "release": "11.0.0",
   "channel": "11.0",
-  "tag": "v11.0.100-rc.3.26522.148",
-  "sdkVersion": "11.0.100-rc.3.26522.148",
-  "runtimeVersion": "11.0.0-rc.3.26522.148",
-  "aspNetCoreVersion": "11.0.0-rc.3.26522.148",
+  "tag": "v11.0.100",
+  "sdkVersion": "11.0.100",
+  "runtimeVersion": "11.0.0",
+  "aspNetCoreVersion": "11.0.0",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "5254d8bcf59917edc1e1abc33bdf2442b77b1c70",
-  "officialBuildId": "20261022.48"
+  "sourceVersion": "297acf930fb0f5c07fd4e51d78e521b4ad2e5d1f",
+  "officialBuildId": "20261029.18"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index 030b52e4674f..f22c2cfbce12 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -5,39 +5,39 @@
   fetchNupkg,
 }:
 
-# v11.0 (go-live)
+# v11.0 (active)
 
 let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-kHY1S4k2aoUnjJJOvyxSBywlDV0WgHr+CBA2EwqF4hqjd6Ye40NSobIz6OB0auvK5j3ofbDQ9yXT4NgGulw7sA==";
+      version = "11.0.0";
+      hash = "sha512-T9BWMgotaWwAXEEVKvh+5ShetSaGVkGPnb9KTSJn12kOy7fsta1S/l99min5DOeeTdXQnz0M1CwoVwHS1iWBCA==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-/WjVHYSSnRAgNi6NV7HlT9Sa6xkZOxWPCzowenyFhVSyK3LBGQNFkkjk4usmQm0Pw2mTZT+DHLPukpR8zYy5OA==";
+      version = "11.0.0";
+      hash = "sha512-OSIHbLWOZLU9jSSEKDsGD36pHyqIAybehalwYddzO5MYAMR9yKGwKGWOFzPYvS/15zS3YsTqygJTkHYs1jNg0A==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-JMfztR7v/l3RjQR27R36/icRx1qLOwYVvp6N4N6BzB7S+BY8OY35Nyx2sywWalTz4lRIUQ6gkI58Nl7BrBBOmQ==";
+      version = "11.0.0";
+      hash = "sha512-hs0BN6Xi9cxFmpaofsHtttL4TbY4TFm6DT5D/hE+UcCxDDZYv6ooQHypjLP5CdLidy1OyyUmwGvbuf+5JieaHA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-j8tl8qNGsq8/x+ulBVTXOjRF1hvMpCm82gORO6xe7rFn3MYicZuWdWOD/6gm/6wsmWqdO+P2QxWEgXmqgkNvrQ==";
+      version = "11.0.0";
+      hash = "sha512-ayOUxbNOZF/+5LIvk+x4a1MVWzezfT21L51sUNjrSPXI9hXyy1RhHGvnzzsFCaY2fcT++B7sXjY2mRtf/GFz9A==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-ZLkg9ghP6xBern0790tFqVoF33aForsm4DZEOssxgOYVqKJEDKk5tL3RA5EftRJARqVx+VgyoysowswyZvnPUQ==";
+      version = "11.0.0";
+      hash = "sha512-3rBJqAlEO+erUgcJ9xNRxB00kBSSsr2qKYuvRKFAIAmnqO3tGb3mv0/c1CWN6gyvzLhF9qf456oTDyE55yJ0vg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-rc.3.26522.148";
-      hash = "sha512-nD0mSN9zKliWuQDKeL+sdOHVd8Y2H9cmknQRxcqFqvjJb0JycVD0xzG1/E1oiUkcqPThrODglG+Y590ouH4C2g==";
+      version = "11.0.0";
+      hash = "sha512-RkPFHxgjzoPhOne9ujHLjGj1PnxtWTUbuntGPA0tRp4mXzvTamWNqO5h5JUj2FmPsPWlj73wY5JBUVWtWi13/A==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-GOv0S96+17OhTgnko3RJV/W6PUxbmsK+i/nXYqBka3MzpfKG03g/OaIbCZYVm3SHdFJCH5+VxDyfxMKXxEXMBg==";
+        version = "11.0.0";
+        hash = "sha512-u0pDMmOLuOqkCcMVWX0HO9OOdC+uU/tEgM7C/moTbrmFPJerQ2fbjEN7zNJ+KYtH4jCQ5XzTbIsoymdMAIr+gA==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-k1GHIvP+SbCMKjQheo5byLtBbKDYXg3jIXIuNSwmz0JGZ26w+XWPrZXZC/FVC7K9x93hu5qU82a5ZqCswRRfCw==";
+        version = "11.0.0";
+        hash = "sha512-NmDXtioFmF/8XbCH/jTtoX8vGoa4Pw60vmqfsUHF9kiZ0eS88oOajDJcL/T+GY1NFUYqZlzP4v1euHO5Ew9WFQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-0L9BtGU8BGFONAJ7EG1aZiYr9NICkZvbfRU50hQDn8U/wdv6B4sZd5gu6jZ/wq4Bbln7gGSBMClxkUBW4hFQ9w==";
+        version = "11.0.0";
+        hash = "sha512-GBpS42JV6HFr3UyQxF1l+4eHEpWsF+TfzkCqLMCRHTlZMVdRpPAYZ7ulGgJrOSWyEaonq8dfRcQWO921t65V1A==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-Rhrw9lnZ4O//ZXPI2C8jHIDrHg5Yd4e5Zww9o/ot9rHIF2qE9Hf/+0bYucIEPAq7kDfv/OWkZo94VzC6tHbT0g==";
+        version = "11.0.0";
+        hash = "sha512-Q+UdOC3WgtWBYQGeqZvXnK1yleWvjUATwO4dZ4jeyvZsO7o0MtuFEgLG7Zk4Rwpiv2kU/Hg6KG4JRZHNTrQzGg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-IKe2pTQj7SHSPXtrhSekhNwa1h32Zkbpi204Q7kFXQAGEWzhA8+SiCkOXVd6zTv2sOsrhVgEtx5yT7DLrB1f2A==";
+        version = "11.0.0";
+        hash = "sha512-zt/Zq9OMgryacFiq7sXbUv71lG7Td/MpYDiUoa1BHUgauqWMOEuwxKjmn9lxKMxsUkUPtpA/7I4pYeJ2mwbZ0A==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-0XwNaAdsgOfAzOmvPjnHoeLpEh2KWbXnPc1cdF4qC35hGJBglWeqmz7vMLM3KXFP+qb+mDaNjYVlPUyHA/kWPg==";
+        version = "11.0.0";
+        hash = "sha512-zZOw2mGIt6uffkMlPjjL4ynDNLQmlBxBmbic9sjNM/wmG/GTbirX7NaSXU4Gv2CUpEbfTE2EdI4sbmGPiSrU1A==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ssb3mxa72ijtjOVg8QvFKv2l5UBcGzPiNZB3Se1hw9t3OKbGE6sdwQKtpLFVhm0Z0BJFEfKehaPuXdQqdAfeSA==";
+        version = "11.0.0";
+        hash = "sha512-ne7KTc4ahag5Tc+bNUt13debOr34zkqF4QzG+6KmMpW6gEEKTkfpyYxkRYbbLYm/6RvfVD5qriMW+e5Bg/EeFA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ygYBRXt0EmJSTmBECe7h/o8+Lb1sB1tSvqyZ3pQoB1e1id9g/YmsvA9hJ/2VDq+hoaXMANDn8wPTLGIif5vthw==";
+        version = "11.0.0";
+        hash = "sha512-q9MeJRsfKe7eUgy8lYqRQ8h05kbzpIICTdaxEhw0YgH6d9EV8XvO3/3z27JtmsVML7B7Pg7C6y1/+rNNapF2Vw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-gxuyUGgFGibGUBgdXumqsbQeXAhjntUQIM9H/yvGIQ1TUENLGKj4Y53vkWptVyyl5O0LIgooTcypaBr51fhvjA==";
+        version = "11.0.0";
+        hash = "sha512-qb+zrVUr3PuuaoEdB7pTnJloY8CKdgR+tcPKJVuSJ46QK1LC3c1ipnuk0qfXu5uQA5f/r6+ADRvk3uMeqUbgEA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-aHgFoZ2aFzxJysM+fdxuciMLIz0vDn4pWbJCX9Pz+wGngxJvIoUiW0lVldHHlNOB4Vj9wTO2te+zvOB25KEYJg==";
+        version = "11.0.0";
+        hash = "sha512-T5SXOaUki+dUpBpK8cx19Mq7D+GDcFAhGjnlynmPWYxb2Fb0uHKJY2puaddWykc6Lk+p+9EYT6rqv8xS5DihOA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-xwgs0SV+QKBDlgEiJeqMmTxlNSQ5KyLELd2MNtGEDl9MawtSb+KFvyZlVy7f6ROCG1B5NUDXz7FZ+LKPLgSnUA==";
+        version = "11.0.0";
+        hash = "sha512-v+ZwkFL7RNA8zITberrf5S2VmavnnEsa1Qwjv59x+W/t13UOtGPadz9MqOotEw1kPqjw15FUL0tmidd8P9YWVA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-dveQwEJgGBL8SJkBvdQZe5+Rb+xo+uBlCuF0WkHAI3hv2/Zmj2X/ceikVw9yNVSdsS+l7ltP+6GfY7dxLgfHTA==";
+        version = "11.0.0";
+        hash = "sha512-jmd5E/MpDgZQHNuILvPzZWwmoO0B1ZpzFO0UZkOX4kwvOVZtFV6QKD8WRrNU/kc3KS8kIMEgsl6cdfUUyT6OTg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-YXk9Ri0JG4pvCi426q8MvF+NTE8CLsLT3pQ9iY50ZLzsWf3dFOwo5wkXqb72NDhyz90zO5R5SMUHfzLNEzm4aw==";
+        version = "11.0.0";
+        hash = "sha512-PXbtB4zdHlNDyd15huQP3jyl+Mg9ozNrrbLMOYybIz3SHu9pi6IRjVRYo4Wju2YDDF5MiqqVyC5X3IVEATqDww==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-I9YqxEgscSjr5sYKphNswT4TxFTk2yG7RnISgNeHgslx26+AgqFYVMZ6Ibqf8j1vAdm3z69M8/YB3MevNVaZfg==";
+        version = "11.0.0";
+        hash = "sha512-xJzsd0RejwW0QS3eeHdE7DOg0r9gChvOUdURR/2RgL5DTdr5EJv8mYnHsiKQ7RGI+oxy0zsvcJhoCkOOP7TDyQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-Wdta1pwcF1+xxCVedkklZejw66RzWfM+Hl7aGaQnpr78Lc0K94nmsyBTc+1UzbywvFBbKUF/yjDCDkcUK8SlYA==";
+        version = "11.0.0";
+        hash = "sha512-nPMMPwd99663FCtMcny86KgvBHYrAN6sNAm7jTAEOrh/mhNWAKpaOKj6mcwapx3bCZsmhUbIBUuo9vBnwmu5Zw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-rPzdI1/OLNTBY068wEq3mtP5M5mMnLrz4umD4FKqyI+Qk+vcszwoLeWyGAL71F5MteMidz+ac5CGNcPHFkmFPQ==";
+        version = "11.0.0";
+        hash = "sha512-HuQ7wOkzrG6QhKmKjx9bOmMQEuFtpLVc5XV2sD18WkqYDJFdhuLgU5MZx3Hv8eaMCMASA4YRuTuNVGkcaQmDpw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-mrrdJRzFud1vKPZBJI+kG/bTDcJCDXSOIw11VB+MVybM0WKdlPAC4/WSw8lbWpnL20nDlPXlzO3SisQiQljUAg==";
+        version = "11.0.0";
+        hash = "sha512-S/6imyAhWNQ5lauOZ6lkR8FzHeeHQQnghY3q2kLWaTScQQfAerUeOWT/wUgOGEOT1YUhdO/qtC7GSatCrF4ENQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-lcwQOd2lh1Rm+zbXLrSsN8K2/ioa7zLLeBWeKJHcI/vCvRZNoKtdyAgB/LdCVLuvoss2LRKqwI/jN4jzUrt+Ag==";
+        version = "11.0.0";
+        hash = "sha512-q2E3tiO9/AYh1yaZID0XrM+BRHOzH1Pzyhx3wPRm7CuZbjJhIxLncEojAnKVcXqK+ljq8u/2IJMVBfy78of1FA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-au23m99OD1b9JlNZrEU/QmyVK72KOEGWPSIoYiVrOpxCZjhP+WRmETR/s+W38/TBmu5svwoc0hdM6s81NOxyZg==";
+        version = "11.0.0";
+        hash = "sha512-3JsDjxldjNm+dgfSBj2wPDvYii+1R8N7lAEe+cKp9UuNsmwMPw5RVS5y2HXaVhvH7WGMMTZ9tcSSJIJjeF9ccQ==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-MkTvbmIglNnO97j/IWF4pDueVWPiuV0uwCh8l1DWcZaZqFiJHJWAn7AT1AZ7GdgDbUiwnpkPtB4qiCjBTptkUg==";
+        version = "11.0.0";
+        hash = "sha512-f+eY6ez6hHBY7d+Xv3YIHDkcEUpTwfDU9ktz8wgP57KuE4TmaS+QA0NTlJ6m9AxawTxhd3nmuz33tOu+3HZVhw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-IaaAKrGJDjeDpeYXy271j6Y2VHuzadeRhV66UYWF8Sc/+DnedKKikp/Zbs0QUaS2rqFfIUSVoQz8QQXHEWey6g==";
+        version = "11.0.0";
+        hash = "sha512-6AAOPY0b3eAZYafqusLl5dh5csK0bL2aP/j43N3Wd2uthXZ5rKX0zlEbJPWIdUeyEK++vQtrfndNkxNpBYEwRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-/BhAL17QE5izditAizw3LJnLBv+OqlMoGmlmYtGv5QSPcymqngnHWtYqX6sOa/uRMedShdfBV3WECee2SV+oVA==";
+        version = "11.0.0";
+        hash = "sha512-BpdcM6l9Q2y2M3p7GHSNaow5C6oszJVc+8/aUkxIutXKUHJ8cAga0Wu1OdqXsV6SAqgwSXsQnUOt3Ixpb7MW1w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-GhZZaiUpHoP7t0rGjhlQzO0QfOZdGVPFm/pIi04pV2XmhWj8r8u0z4ZEABiB+QeI0F95fYqgEJGfG3pg8gJPUg==";
+        version = "11.0.0";
+        hash = "sha512-TLN0UJ/TS7qOnCk1K6CEERu5dgU0Ni6yTBLKccKh3D999EV54cdQftRr7ZL44zumnd+ZH1ZqG6HwNkJUAWDx1A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-hUR8wo9zpFfQf+Z3NQONUvStGrHo31wJqFRwFuLX1EREg3yBzjXYQlEZ6iG8lTAqoEzO4uWQaPoV7fF2na3QZA==";
+        version = "11.0.0";
+        hash = "sha512-MY4SQcjqPI7mTBs93pFMGyyYHUKFgDvCRqLjHclQcWZzolwb4dby7qTdzWH3caaJe6ue/xQHt29gxpg1BVT5yg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-cC1gQAK6ZK6sMtIjt42AINLQ3xRf1d6MzDuD9XtCK5eqcPf2GirBglZfB93DWNd96M2kuKrJPYxTcy1MGnhuRA==";
+        version = "11.0.0";
+        hash = "sha512-V3VbsbAZcDWwyGK1HwrzQqA6ObroXDlHurPYzpvELA59drHf4FPv9XuBu5fZdhBiMpm/CVRlZSnLeVjdnpeZ2Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-YSHwW+Jm58mM1K4LkvW+F6bjrFMs7vPuzJy5RA2Y7YmSVQmHqU/t46S5pRxpf1ierlf9PuosUbH9d/9FhuQ8bg==";
+        version = "11.0.0";
+        hash = "sha512-toxKEygvaPBAhMGIX5+yy9HsrVV5mbqJq2xlfJWs7DiFtqH1xBWlTdfdfHAyLZQkBr2WBYSpp4QDlmYQA/kWpg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-YGR0HzEe5HHEiCxQ1HcdMTrv2okOrR+ghDSp3NTjrJayKf4QwVL4nZPxGcHbyNiEOcT6VgRxDFwO9T7HuzvxuA==";
+        version = "11.0.0";
+        hash = "sha512-lTVX2CM57vfwDLs49QSjmRzalPWmilKqia9f0BTMHPnj9oJogZC01zJwajpPJwnEUAFQJ2BxjzA1n4+QASpw4w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-+38O+n+hBJvguY36HB1vb5JKPMVSLJCVOnzMsECDQGjjNHbD3nYQ4MdPEPdnMow4xPA1BhFCYIj7cyusuaCUHg==";
+        version = "11.0.0";
+        hash = "sha512-NJs6HyiTYX38zWgaZtQsRRs8i1UHMyJRo4frCCTaYnFDL6Z+6pGyHIVry9Te0Ss8OJFrT2Wg3jL125JzkiTCWA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-u0I1eV3Zp6iNd2Yhp1h6ZcrfKqjqWvMX6QjTagnOOiq7nWDd61Oi8buVq1AL9H4fPK++TnI4OzAtOKcoZ7JGDw==";
+        version = "11.0.0";
+        hash = "sha512-n3dxHlyoLZPOjeQ2Ueb/lgKmdjF7BoshmJWGcd3J5V5v4l6fO25McaMLJGR3OFWRa/dIlcCAADcg/FC4Ez7Tag==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-zpnQ46AGuJPn1JhrB12I/IKB+wX3DJ6kTnebnHHcCOcAM2qZMYd4YvqX6LsTCOgVDI0jkFeq1cbyIJPOQ7Hezw==";
+        version = "11.0.0";
+        hash = "sha512-7G7Rtb4wsazwSr4Q8XOwwfjfSPRw2id2hcKCGu58tuatIXSMVqFbbJqFfmdY4KugZgSKZEzK6q0J/4Lj7kY4FA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-JAsf6hU75ApUzFSHZweMY42Ww99EdEYnrXjoGLjaPUZvBnffYlmo0I2eytznYY0b1MJNGLRnojBXUlj3BWeQbA==";
+        version = "11.0.0";
+        hash = "sha512-p9VMbSVN0vWAf1oj+NTm2Yuki5lU+7evJplPeiZ2C89B12L6Y2JrTAdzvETFKFzHPxn/4cRmy5tI4tJ/Ed5hbA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-aa5l0dbB04tqv5gZG36jL+isSM9xBxUQAPDEK+QQgkiGmI2RqG9pVUrR/otB5qxjm/0tNCvYTHkqLg3rFEFEhQ==";
+        version = "11.0.0";
+        hash = "sha512-92vCWKQbiW9T2QgCRTwiHVHpxpv8fDAOiCRUnlO9QkLhd2oWGKJt9zhHN4mbd7Al/WmBwD+tF0Jt8Ux5Ofox7g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-Pd0oycXZofFW2JtfDiHox/c29Eo30wVG8AvkK3CnkALoUeia2nnVpdT2HRkmh5pAT4yGYR/yYRZ1aAhtQMCByw==";
+        version = "11.0.0";
+        hash = "sha512-mYxTR23WyWk1zoEfXJsOeSL8MKNTE2hq4H5hzRyUcSmaOWi8EnO1Jwhss2LVf8MZ1PwSNcYHUAhGNTR7Sng9fg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-fS2PEsXyXui20naQgEhEUpKuIxowq6yCHOjRf1pBzTQyxpVFPQZ4lg+jMAATSc9A1MdxYpoHHhn5jdVYvduF+g==";
+        version = "11.0.0";
+        hash = "sha512-16cihOE7A495QuTyafvX5omOfHhTKMsWGMjz/YcL+X5xo6eSaPLz0xGXCLnKK71JH5b4gtTa6pcU0K2GqNPtTg==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-b2LtE44JYQe7BSAR959PHfmTnWZcUIKsLA5TBqafA7/rzDhL7p3r9zwyaE/S38s/E8d1WtRjRbEvWWZJ0XTd1g==";
+        version = "11.0.0";
+        hash = "sha512-olJxdcb99llzobwmN0i+5uHfp6eGlmZ/G56zOVknZaIjHJ4nmlYX90g8w4/gFR/5VSYgUQqNJN9lL0Et4KsT2w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-kDEOu69FI+vSXYqdV2+DA2JQdNZ2slSGNzJdhNTKW0jIRvsf1YEwF/gYnzTz9nsQGyc/OfAjI4rRQeNNrFhbZQ==";
+        version = "11.0.0";
+        hash = "sha512-gtT8FBMW46V/+AlxSyPdUrf2bUkKnYyuhHB2qRovyAmcI0xTWNJiLCPyAm2C7iJVhVjTtBXfnAdU9Yg/lmvdDQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ZcIM51aTbcx9rBEkXtt+iToDeZKsAoG8UusAvkmXOiHI1QkfIqvtT9IffqVN/7VG4J882COQt8+MQKeLzU2wyw==";
+        version = "11.0.0";
+        hash = "sha512-75py6MvojGH09EmRnzX6/7+vS9CP1ccdaYiJRAIAGp2QZkg3LxiVP4ucpp3FeXxsvPlgykskjREUIfYv4PgTMQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-gyH5c3dFibB1DwuuBrLYOYvwyRqos+u/1kOX0X8tCkRfLicju93JA0rb1e/o/VWwmp08hjX17bWBjMbmmQuGmg==";
+        version = "11.0.0";
+        hash = "sha512-7Z32KMPRiNiNz9hNfU9C1XD6nwCLvWweOUcxOPLgd0IOmlnXMrx/mWE+oxrALShoC0Um+a7uGtK95IHHi+xeoA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ZOcV8kwt0W5yUzAlIuOrhx1lrlYud4ACVDtx4OwqaM5boI7dKMAjzVgdynd/Z+3vV5abFotJIj94OlMsw3MVGA==";
+        version = "11.0.0";
+        hash = "sha512-I0xdqbcpQ0r6dxnOPsZ98Cys0M3rYYM+rVCIEJa8FnmtBcm/A23ctL/rXqP37nfeHYYHFvGyHqquJ9H37bwKFw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ac4xfv7Kf9NGTEP5SH2uBIFNAO1jIOHR8/8ORiZCmTq6UPN9GVuBeBljMIyTiD6Jhcm1jQjKcbPP0WSaIVTzBQ==";
+        version = "11.0.0";
+        hash = "sha512-xHa/iREYE9+eXD+5zzIp0zrdC36ynD1JCUgsvwcRP1aPPDXNBjBsWAxZ/QjTyg1maRodmQZuhGQaPPCQyhm5NA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-VheCWZGqZf8D6MEpzEd/7aITjnz/xlVoJ42Tk7ZQxMYo5ff004DFwyV0EdXaB6lpYj0wu7ArGZVqaeLOl/O4+Q==";
+        version = "11.0.0";
+        hash = "sha512-htiAZf6v408Sy2KWvnr1OyG5iA3j1QVZU/skpgQBq9lVoeSH3W4VnenkIkGZX9rr9OOkp7ltlV3kRxJSiCTnNw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-6iEEdXEIhbdiuNAapKllrsJ1v9axOKJHP1GyAEUSOukxaZ7irdaW5PgGCmHKDSEzQtLzaA/c3o0Kwu9HafiCTQ==";
+        version = "11.0.0";
+        hash = "sha512-LKNz0mdfU3NScGQ0QA54EtXvNAgD1AHa8ikVFkBTXii9DRs2r0CepjWHQS/YNDPHP1WIqJ4kUvPG9y2i98yLpQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-s1JKoqe9iPH3ZmWjo0s5sRNTr9B9cq3OKJ4VrynD5vCaIwq/G2MW+Ls5H13WS1BSglEiOa7gxielAs/f1gHFoQ==";
+        version = "11.0.0";
+        hash = "sha512-tDB97RXC9g0LgXMmQKLUxcIWmVOrIT76M+hOScJSmdxfBuN8DR+vd0/Qz8x8jhL6V5GnFbMb4OzuRpMZBuCUjQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-cTeVI2EzjjH84E9aRmx37E6oiER2Cs5TfiA8dMtGIhOiDaHy59qNhLdiPZDqmB4uHfFteb5b1YCEL+/PLDrXuw==";
+        version = "11.0.0";
+        hash = "sha512-A8EYv/vgD5ZGS8MTTuSPjCZaxp2An1UTA5GHPtTTgw2cSy9aze16xCV66/shRaiaWmUl+Jfci7w9tGKj43jjtg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-qHmkfgkszvM1KnswykllIu/gZ2XClVyXbEgG9LwvMTNzscF7fsk33G7DVmMmq4zr2aB7ebOIE0QBbYZ9pkOPRA==";
+        version = "11.0.0";
+        hash = "sha512-Kx4BBcdR5IRVCR9PDZj6BOMxOxAOha0P3m1G6ZpYHYjij16TBbnO5xDTD7kU6pakgX7OD5o2rkDzkgZd4id+VQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-7vvVqG713zOxhtN+fMkayPUrbh6pueYPfRxziGcVs4GUY1wS367JoKbvfCHHGAiFDurHxUzVdYvo5WamK+S33Q==";
+        version = "11.0.0";
+        hash = "sha512-A3/hyuFwsTX8taXFYSAgsCBsmWpWSQqoZuMUntiFvEGByXQxXRN9Z+lC4Zi/vma/KAjaDbvEJ5wQzzHW0inYhw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-t8131Cq/b0pU23MgDeEereVt6DRCG/FAFqKdlfs6Z21luxKAayGi2kqEJC/mp4BivbZaSn0Cc7ddSaMY6mrALA==";
+        version = "11.0.0";
+        hash = "sha512-HIKBjFeQGIggKEBjCjMjx+Wdz0eqS9LUCYscK6ikKK1LdzkGzhuGOccIitEcINu+RzYrZ4DoNGMRR8K1ZD04vQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-pPkv1Za/JhLl+GAm/SCQAnST2mdsBoVtbjlz+ffU41xrq44LOqfT7xgh2vBUT/+6oEokIF88qVGrUAAiMMrTVQ==";
+        version = "11.0.0";
+        hash = "sha512-s8eS7o7sXq1LvSCbnd4pPFoVGXgnM5jS7Eoxq5vxCSHX6pUX/CP4e7StWgIMI1XL20Y6hMyoGKdhtJobBXx2OA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-duhiuEyyyTbFsmINi8kxJs+gPIkl39O0INN61a9wzByd4bDv1UrV+0nFVE/s+P9johVO33sRkYr/1bpYxsfCuw==";
+        version = "11.0.0";
+        hash = "sha512-kF9DalxkiPeOjwyR5b8corgkVdReLaZDrqVOYJGse81Qwsc5hi3YeHqTNufkJciZ5GDVeYKil+0iNUzualTHkQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-ZU3vLwDWu3XxdqRDzfW+mwEz9derWGlUBBVXJS96hqQleOfrtSv7iwU/YQPm+ChMBaAEk8wI3vqsLh0o3KKDIg==";
+        version = "11.0.0";
+        hash = "sha512-H/5FYjmxS6EavtoMjj0j46mIWnm6UcxN9wNoUS2kT7T6p4W3cDgo39EwIvICHF+9c9IClm8pJV8APiN5M/oShQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-9WvTu8/kWPU1EB5pkExMBQamgiWadZC6IExalB5xtHAK+NqLokV+r3tf8dhPvx6JtZ77sS/rTqlAOWmW620ucQ==";
+        version = "11.0.0";
+        hash = "sha512-kPhRg+jIzNe2EktJ+SaJ9pxAG3yxx0CiFjfPJMdhsbOv0ulhVBw6YLXN87LSjxX8KijJPJC64lYEcj87BPi7yg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-tEZQztHAjZwDisfiny66QP33kn/brI/eGmU29MnpGTD7EgX3b4gNLzpOOl+PkFZGAq7+u0ZgQ+N51iTB6tIwhQ==";
+        version = "11.0.0";
+        hash = "sha512-9T8ZXN3SkJm44FH8jTmnLzA0mko1En59lwP44/+EYFRE3XicwNA+jmMD/69YOHhRl7IU/AH58wtbCuBjVERKNQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-KZPHGVTOQErG2zsRvCPgJE0jD0ZlqOL07pTaxWp6UJ0xzu6dp3AktPIE6WWZiPjucQZFINWQqfojHRS1/Q3mYg==";
+        version = "11.0.0";
+        hash = "sha512-oBB753DpuMA40AwLZUkh1qaEwIw3jA5YunnkRex6ylrlyiOwWZ0E8qiPL/I34tYX49BVUeBLC1vN4FbPQTOcpQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-lji1y0jbcqB2ATsBx80cIQP1cRaEgUG3FGsjnQT7B2XHwUU969A4hxOjBAVGOUplJ05AnvP0cjjXJi4Cj1P4Cg==";
+        version = "11.0.0";
+        hash = "sha512-m+K+2uqcmGRUYCLuy3yhbPAEaggNQAn8nrYogADqf1MtnosytxLihutOeMZ5zSSSjvs9VhEyrbnfH5/VdAkcRQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-DITNWyCDW+O2Yyju6qCtTGfn8XFvp98ARpoVODhdeQIxBzePrMICZDDYHvxSmJIg173pBtKw3/CIxKyyeRGpDA==";
+        version = "11.0.0";
+        hash = "sha512-VhPErZwrz0HgWuCiMfQ+1gI9QrvmPvIygyepgPrKRQwRUwpQhjxcTcB//5IBJ3y/NUSxKdDCAA6EYDq2Bk77Zw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-c/w426svLaDDIHh8LRKiXjyO5gbI/UQZ4eon1gi23lMLKoWSBxnUa5nBiS7lf5kaUOFsF4u4nwZOp+e4TiCRxw==";
+        version = "11.0.0";
+        hash = "sha512-ii0Rt6Vp8ZGrb6CdVU9BrSCWEB2AQzV51zvXS/PRVzS8Te2NcQ2WV7LFv/hn3mn9Oz3mLqnLLEK4pWX4LVWU/w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-TNGuOrGpbuvOe8p1PMjFLELV295MnvzLt2wYmuiyd+h6pet6MmKns2s00JxZu7nc56iCig6nbTiZnR9VwkPUtQ==";
+        version = "11.0.0";
+        hash = "sha512-q4K/FhMiozgVKxkxPeEb6TkotvLLEPdWXq+eZdDLlrqqVI5mkxI74dzlZEEvgxQTlXU83m1RRhqLZXkv0d1tgA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-06ZE9HRdYfO2ItnTtrKUGkBNuZjgeEJ6TIKqxZOTEXlztzlOs6DmD6PXnMPza1RS02+hGY2qgBvNKiXuaCX93A==";
+        version = "11.0.0";
+        hash = "sha512-8p2Qbm5xYsRADvOtxU4e5LP4+v8gvTNvDOkxMDuxwIq1mjx2JRTCktS/8DqbP60zPfQBcp1Kb3r905bR9pIULA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-bhAhE0nVjdTZVmacJ7JKuVnN86L83zEztcWeIrLlaehHyzQAlG4g2tpUisnoykXRWKAO4HhCRqI6TBVn8lZluA==";
+        version = "11.0.0";
+        hash = "sha512-MxG82z6ujq56k7s/doOp+/4XDQ6fIAwkeo3HDAcFXtIXwMViEgu0Wo/iGwiw0MZueNNlXHNFYgAJHXmx0KHfKA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-qQTjzb/ZyzlRySjDBEoLmrTS0elPLns6OPTgFdkTWAyhrHVOnKhUaL88NkTg5agX7Yc5ODMent/YsTHnaBmMWw==";
+        version = "11.0.0";
+        hash = "sha512-Iza+D5nqohrXwN4jbYSrkA8EMMzdmvjH6qDKUSgubYQhbXGhwplzOlbKCOuqWxs/FuqQlHQbA4gkxKBajecbqg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-wWAndt6bxPny6JrsyKgl12f7Yzd5hf35JAaOSNeMLTE3vtbmIYuWW0gg7CAdH1P/uBNr78AD6pwAEsRcwTNOtg==";
+        version = "11.0.0";
+        hash = "sha512-gT3WiR0ggF8wtTOG7IQNXcCUUA92Y8XKKSj721nRUN3wjuTiWrXa+BeaOT6oiFA5qAe9SWkD2bCnhTddbFgpAA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-tyho9IFTNgbPDijipz5ZyrNj+ArsCIbVqNqawcRSFLlbDSFLyHvufjgtifgG5QQvatnvJ7IwVFLTZj8MXRC4Kg==";
+        version = "11.0.0";
+        hash = "sha512-AMtsb1rl/hpFfXVWujltjWVnBx9lBCxWOExGtvDwmQ5uEo+JBEqZiNrfxH1uTTgYWR6ul9DQnpCoIzolHUUaPg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-uUzbWe5VtrjTbx/0imz18MAYVWdjB7It54ABw6FZATtOSQhsrZw/yFoII+CEtVFbDXYE8d5vCYczTNMQrhUUXw==";
+        version = "11.0.0";
+        hash = "sha512-TV/2C3N2o5hXj5yJl81KJhI0C3tHVWSXx31ykLSE1ZY/MhzaMsrPNcStea3D1LMuNYI/wngUjQueJ/Xdr7yFHg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-qLjmAu12k8JkVDhgXH304GYvbgXRGFb8HlLDL8FE+khiMXxnmlN+Ri3fBdlmD64NNoY6q/BtAikRQlJM9UDYDw==";
+        version = "11.0.0";
+        hash = "sha512-GMxkSsYx3g2Lwc+i43chwdBIz5OXwwEBgPOBI3wh53pawGmdnPTJ1hHn5VQ1FocstZfs0UuagHum7qGwf6c+bg==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-3JVwYpcAIbcUr7nfH51QMiWKKvgq5jhngac7NJmLzY4agJaQcJy7QxT0yEaQxJNbn1D4Fjy1tS46FMDfO5hryA==";
+        version = "11.0.0";
+        hash = "sha512-t2qPSpfKVtJLBkX0DoJIM8DZAUq15usgdiLT/ebh2yqOUpYDURzAiWHY/OG3IjePNiRIvfS+Us2QH3uKhEhZMQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-7qtt2uhEEMNl78raGZLhQqGzNIoQKaL4M6URoH6w7UcP1NPj0CH/FhDEBzmIquUZ5tHejliuJS3cjK25ZgwAiw==";
+        version = "11.0.0";
+        hash = "sha512-7Lo4roW0o2e3SlN2SkKRUvpYv2ibVid0vgNGFylLpGjNSwAwGR/Fe50uvqdtSF1TdKXMOut9P88Z3nTltRAL7g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-Gke2/vSd6pznUB72HsUUnU2FDoz2qFQu2QdAPP25s5OMG64bW95IwND9E5ajQJkKFIVE39bhLd6hpvpwsQRrtA==";
+        version = "11.0.0";
+        hash = "sha512-ZZQq6Upo0OyYCtNDsF/n4msWEOetdGlbPim6KMdKVQpJ+6pliMmVcw8sIIf7WJZhbc5FQAA9q9Xavs0I/RubSA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-MhguJhaxwiSBmZJ1IlPnlKSmaTAOZYtWdpJ0uh8+K8csIr62UWVySjt3HZ0IX6h0dCJgHqpxdQcrdivDgNt3SA==";
+        version = "11.0.0";
+        hash = "sha512-BGeYTES8YukhLCp9s9OdvFd1Tkou7lCZEL7TFLVXxM4UgyOiAUowWSbMG/yWuQWL7gB9R6LwpzXicANhDspzBw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-qBlrCY+7+NcHa2IYCBMFxJxp58wWIjD0m3i74va0OaH2O6/AhAa9dETX4gtUMhpF4IEsiko4rZNQwLfDocYzKg==";
+        version = "11.0.0";
+        hash = "sha512-TxRXlVbdDsRJs2lvz6shwGv6PEJVPxRInv4vcvzrSl3DwZkW8OlQMN4a13nlmQPq8WIIeC03kBwY4XAi4tnAZA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-97UhKB1JcpPs5OgVo55QZ8qNXhMfMRGfTcCLPBrN4vyIHOSVPRv/EYTeE6XgvDoiDVF/qdJai32QVVboCfGL/g==";
+        version = "11.0.0";
+        hash = "sha512-9O/qEU4eo25ErNDwB3JhYuchjmDgFRvYYlBbkqujUOXcns1HUEI77YRyCNVW+sv4TKnJj/sr+FFB0gNPzF13Pg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-nIioWValWLBdCRGyrwLeuZETLcU6epMVu+Qetwu67lJCcNqI+OkpRmlBIw1gtY/1ZZHFRNztrpXVnNRgBnWzaQ==";
+        version = "11.0.0";
+        hash = "sha512-no9c1EzoYHB4wIOZSTU0QGJOj02tFBt1f66ghlekAaAWWeXFA0dloUk/LYebqXLah0THIUEU/y4kBCm8LmYIVQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-KCau1sxmsgIi8NUp9Jf2TFnw3fE06WkmDsz5Lhj+TpAD9FbNSIrZvCzmUPpAXbzG6oba19f/H8S8yZKBJOYanA==";
+        version = "11.0.0";
+        hash = "sha512-VLNkRFjOYefmoa4qOokVczTCIr3Q76us7nkYSLCKv4F28P6zO9apUhmRrjfFXiSb4XcvBSF5v/0dV+B9rJVsTg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-B9iYc4iAaaj7gX+jdBUyf+4S/d/KgXtzwMwafQshGQEFfOb/dmTuORyRNeWfEZ0gXLFb6xKGIvjNpqJddlxztw==";
+        version = "11.0.0";
+        hash = "sha512-OjtaWSW+3LxAxlsaCGNiJrfuiffvWzbRka661XjSwoIdeY1KpKnlJxfkXoZFc1Xih+hzVG/aCMgYOm7xKe2yPw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-rc.3.26522.148";
-        hash = "sha512-T5LJsd/cLVJjXw0Y0Tc9lByuFZ4A7IhGhpys3PECZpCSMJ6xofIbYlAZrARLhcB85BIEb1IcGYYd04f/gxAtLg==";
+        version = "11.0.0";
+        hash = "sha512-ARpucuwr/Wyeme9rs+R7j4w+fu9E7gA8sEO5awiiC0Kvs0yagorS8D11nj7tB1LA3xQeW1U1si1X+BE8t+tdew==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-rc.3";
+  release_11_0 = "11.0.0";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-rc.3.26522.148";
+    version = "11.0.0";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-arm.tar.gz";
-        hash = "sha512-KU1mvIaSviz0eFYzek6B99pYPjNA9IfqBpulV/XBqxf3NcoTMQcunOXnnva2QlqPUHRti5q6cYu0gEVQDiiUKw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-arm.tar.gz";
+        hash = "sha512-WjioFoxrJIIsd1XSgvz+uB1gKO1HWRK4ysEASZub3XWx7LYlBC7nI2CR0Oq1o3D43rMevuhOhH74Tl9b5NQA3g==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-arm64.tar.gz";
-        hash = "sha512-4xZVNlEeaV43FoxlCtAqFWQ5LDAA8BkWiqp8gIE9weFgSxX9fIo9Dpm0i6tNVKjWGB465L2yqJ2dlUirvbvR+w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-arm64.tar.gz";
+        hash = "sha512-EaYlxaFmJ8+zAXlWcPPuId60Cw0fFqykASUbO1qxAgXLXvhM2qJyWk5qmmJ+y57lgjGLdggVA5df7auITvfqSA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-x64.tar.gz";
-        hash = "sha512-TJMZ3K2N1bXq5zTa42MxADp4TkJAE5XPXiSxk5SplVSUodexf/TpMh2TzR2WDKjGbPmoSekNHbfDWlC6VPgmDw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-x64.tar.gz";
+        hash = "sha512-T5TWWnxTS4LSUVPhx0DRqH2by8kYeTXWn7FPnd5fsoTmkwK94/4oGP+W6awMYtQ4Wqpo2Pbzy2ACqjnIWaJS8w==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-arm.tar.gz";
-        hash = "sha512-C4pa2wm/ah4f+A5y1CPEeA5R5zLZZeSde0b6kGhWxtyvpN9fHGlQPL+bzSA0AsfnJAfap8dbGt1A6Ah4s4UTGQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-arm.tar.gz";
+        hash = "sha512-2Nt08XbC6dAHS173RpVl05/UBgOvJu9DQs1TndcDjsuFuwQuwgPdn6fGifN/lAIG4vi+/rzrdZO+H+w9YP1g6A==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-arm64.tar.gz";
-        hash = "sha512-GInLGUtUw+ILSz2j5a2fZK2qg5vB7jhJTELvplsdz536O08NAc0G3Daqu5pr6YLjFW7uodn3But986YrUY3TxA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-arm64.tar.gz";
+        hash = "sha512-EWPvcPxSGR3omNZMMYOhhdLtDtRP1htRKie482dPLHtzPaWOl+lJE1tMcr1zd5nnmwGQEa1JqAbZcL55OJ5jAQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-x64.tar.gz";
-        hash = "sha512-hSD2e85NFFDvYDqQwltzPvpAOT5sGQSMy4LWaa6LalidC3Mjkaw79BlV5L1zTXnXUdc4tCCqVBbug/WXiz3uxg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-x64.tar.gz";
+        hash = "sha512-Y98nxto8bg2V5XW5sXxlXkuSsGvsHsyZkiA1AdKfb5xyWK9LMb4KqpZZscfQ7P87OT+pyAtb//vfnQuVpigP6w==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-osx-arm64.tar.gz";
-        hash = "sha512-qwIZyZWXC1N7D3nREsA6kAxruozh8lYWs4m+dkh83I47EAZbWv9YbWtOuP/hfEnBOtLBDz4atsWLlF8R4sYQEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-arm64.tar.gz";
+        hash = "sha512-YC0BTRu8YnfUr8kqau4RwuqRdzlmmL6RuwHMuwQMqgq+jAaQuSq6vrCdZ6DrYgHCfiBq4kJRp3siyu7CcwyVbw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-osx-x64.tar.gz";
-        hash = "sha512-kdCv55xDVeJ2NBoQ+/2L/mlTWFw8oMLV3AcGGFjWO4MRvNCbLeOfHdsAMMi7nRcEQq6gEJIA9XTkMRSAngmMQw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-x64.tar.gz";
+        hash = "sha512-zWNOAeqnJ1I+7JEzcGaDESGqtKoly+rTEab8C6A+o00hOLHYADgYO2xYRtNjk2Jr/6Xqa4hSabcrTBEKU6+U1w==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-arm64.tar.gz";
-        hash = "sha512-py4nmoz769QHoFPG01gPeSuHLpN6adzbc6iyEyKQ6jla7PqjiXwYbr0fdULgo5J+DLB9ya9fVgrlLlCM0lOBmw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-arm64.tar.gz";
+        hash = "sha512-FEgVl/NN625KG0rlF1z4wpDugm6X9JSkSPsA9q2R53ZbOsgwHiCPBSeiPNVRzL3L5sP0s3V0FQ08S/c67RvNvw==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-x64.tar.gz";
-        hash = "sha512-YNSGtSEyNTPycenaooVlRS/Fi/tFGVvZmgbYTIi3Mgj49fUh1aeve/qYaFT5UtxkvrwqnHYDo3z/WM7P86oOfw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-x64.tar.gz";
+        hash = "sha512-TGH5DnQ47jcC7/GBUiMB/rYRPwkNokRwxWpu5n4hSCSWyjdM8UqCi77XyJF4RZYJsDEJfMVFT8qCgd8jAVjl0g==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-x86.tar.gz";
-        hash = "sha512-We8O1qdf6b9oPQgRugg3DXg5Uh70Wm/g0jHZfCG/M3bmrJ6NL/kJb28BoEuRRmAjLR+thKBJe6XxdWeeGFs+uA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-x86.tar.gz";
+        hash = "sha512-NY/l54dnbAM8q+LG4ohUX5lkBUeo9p+/doQTwoBCDMBCqVgfh2oqh06z12ElKX/V/Q2jCbTU/Fu3HmNfqZq4yw==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-rc.3.26522.148";
+    version = "11.0.0";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-arm.tar.gz";
-        hash = "sha512-Gq1g7iJypfZOjrNENbhF3hmek2jgxczP5cTs1B2puQSfAC6ci/vrLC3Rz00luCRgTAlg/q8/iSi75T35dyIDLw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-arm.tar.gz";
+        hash = "sha512-SFeo8sTsLyE4GRaSOyxqDpTWmtA4Cr/5pT9/magLUqALKiQ4yGUAsnVRBHIzsdQWraherSW5Y3yA6bgiJ0AI7g==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-arm64.tar.gz";
-        hash = "sha512-+3A2vkgI4kA5ZKrp9G7tVksJwX8CA2sR4ArHtRAj506Zv45UzDuCTfvFznN6EMRDLN8jODcBENMa6hyYlT1AXA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-arm64.tar.gz";
+        hash = "sha512-tiTmR8cuj2Kg0YaqlqrRsRNzLow58BC+b5XsAm/rJjMYfjPyTDr1Fo2qodm0uwu5w5b20XLRhmC5Zzu1B/qfRQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-x64.tar.gz";
-        hash = "sha512-OwWSg/aJ1DOKLe4z4bQz8iGPnXVOJbloIf9oKB6l0PNU1PKEu6ANi1lM8sFmUxWTtTjj+DCKNJym6ETudMA+uw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-x64.tar.gz";
+        hash = "sha512-0IRuetSmsH/j+3wDOjgeaTjsFq++C390VP8vm1gkfLvDV1jMeFr0JDhcRXLIAQYMvWVqgi72JPSQfTzBChaggA==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-arm.tar.gz";
-        hash = "sha512-Buzad8NgmWbc/xyirBYLT1IEt69+NU5r+R4VeVHLGZmCj07bZZmuSfrYE98qF1eaKptIod9JKadNNiTSmVR4QQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-arm.tar.gz";
+        hash = "sha512-28oF4CpsIGyT0C/nrLbKn4Alqsyj0XsTg/JdwYt6PAnMLCEF0L6StqESc6W7Nw/21Wyuyl3ggF0SolH0pEiVyg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-arm64.tar.gz";
-        hash = "sha512-t+aV40gmBwcCSsHsic5EvkrlAePh5f161z7IjmvmKyerrz8+MVpCXWRGVxvhinVhH6qsLDrQdIvj8CUtaqKm/w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-arm64.tar.gz";
+        hash = "sha512-ezLVPuHJgHj3HnO1EDMq7KenC5dPONkyAYV7qLiHDg0XXx0gaxXN4D/RReEwvPhufFdJ5n7+wg/2LeATIRn34w==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-x64.tar.gz";
-        hash = "sha512-F8UcljPSg2B8moI/I3lSiUQ596Yovl2Rt127oEAOOswPxBMdRoHL+1MnRIyPGg1ziIX591y3vcFd47bnWLuprQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-x64.tar.gz";
+        hash = "sha512-heHShhBxmkQRn/cGuwnxdIc4CkfW0EAK2tcoiLos71XoDiVm0VsoEq9ELs3kadBdJy4V3tBNUV9ii0ClNFx4VA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-osx-arm64.tar.gz";
-        hash = "sha512-nWa1WBCQe2b2YHQiMo8k58ipBDZoiT8m+96oTE/UkcCsdWXAWI2lm4CS5abzXNA1Fv65VfIQ504uY4X5fLsacQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-arm64.tar.gz";
+        hash = "sha512-HgmUPA/FgOR4FyaptyZLNeUFLHgSlhmxArKVlS9qh+GAXc6Fhk7aDdkTqzjaR2SbqWqAQ6Y43AvpeWhepvzHLQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-osx-x64.tar.gz";
-        hash = "sha512-NmBm14o04SFJfh6nlEy+aepu8NeOurvkSuXt8QJTK/yTU0NJtKjJK0vBX/Mo9MUxphI5E+7Xd9pbORyT7caIqg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-x64.tar.gz";
+        hash = "sha512-HlzCyoSZG1NyBRdAgjNq2UHhYS6j8WMZOtZ66UzyF1LPWQOdkiXPF0gWXk/rlclTWQC795EIFEvmEE3xROyl6A==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-arm64.tar.gz";
-        hash = "sha512-p3AX5q1z2WLcFSCDmIQbyxpbVS+jx+PNikyQnAWVRtNt1RkGyboNs0jREwjHV+ZyArNigvlzumQ5WAa6sLnRUQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-arm64.tar.gz";
+        hash = "sha512-iOLC3AIXzxwLY5qRt+9//ixHxCNuyGgF8FB/1bh3c5m6CVoTLxSTOjZSpD7GnovcJtmtqMUjljtj66xOUJOgBg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-x64.tar.gz";
-        hash = "sha512-u2j9C07UoiZZaTua/rvz79nCzjVfj6x2ThmE6wZ+O0LmHSdQkBBa9w+9L1Gkr7w0029NPCbMdk21qBu+9SGmsA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-x64.tar.gz";
+        hash = "sha512-FpdLf6y0FkOGeFqyR/yDI1olDnyXFo6vj0aquxiE1Km50jwLRCTn9HZJhSNw2jb5nOKXSGL254PF3ve4gI1k7A==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-x86.tar.gz";
-        hash = "sha512-aR37LBrvkcfxTVbtD9dR3DzX1ZWug8ccc0CBeswtMDSckGCp1sV8HVTNRhZ2yXSNq8FQ3A0B+2t8rrrBGyn/8g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-x86.tar.gz";
+        hash = "sha512-ioSjT63JVPihYrmDcXFXrWfafwF17wTZXv1nNaVnqkaIA/iZ8f7rl2HKRrfvTiVfD7hD06qeclyV5LJT3upC1g==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-rc.3.26522.148";
+    version = "11.0.100";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-arm.tar.gz";
-        hash = "sha512-gE0bM8TZQV7BtQB37+ftuhkR6JZ3ldNE1D92AvXNPkQAuoyxAsY70tmCetJ2BWSdrDvMAV5gVSbYu+/FW61zeg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-arm.tar.gz";
+        hash = "sha512-KDDlzM8VKisqcmWA8dmXmbAbpBN5jzYu7K6hzQoQU12m9aaLNHfbiXJWTmP3+tNQu5QLo0UEH9A36abg4PlDUQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-arm64.tar.gz";
-        hash = "sha512-6HiMuhh3kqZL3FST2kwpBmBw85lrDXiZ1PSs4vdvfxASF+iINFIjlKoA4wbxyVBvr3T1zSN5++4xSwCsjzS7Ww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-arm64.tar.gz";
+        hash = "sha512-z6JIuxN3YG6GhgL7W01m+ha3VGFWWTk30ZgvfyFC5t7XbXHEom79q5n4fEarQMPGcqsbV+9/olRJ7+WxQKVa9A==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-x64.tar.gz";
-        hash = "sha512-d+9gNiLwYyzln8YxhxydDsDHQCOZg3xlnq1bb8fqiY9/ZKJjLs3I0zMOYIMHQWo2v/kKTRAXkhBIlnYWe5uA2g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-x64.tar.gz";
+        hash = "sha512-G+ycyi7GibHoAkW4TytTyUQdGqbazPLOsnSQdov/qVlU+lhb0nXe8xBp2HTVQ9m6nmWR/preLb2fNOxcD9AFDA==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-arm.tar.gz";
-        hash = "sha512-l5ZqDqOYcjTo97c8me4x2gzba8CF1OPbfW4ibzctRi/Fgl0ijrfRlhV7CNv7q8xWhZ/0R8bec3TGmFVfc/j37w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-arm.tar.gz";
+        hash = "sha512-NZT4C+XcG3bvZTYEywBZbqSqoZiLza2xPjaPU08t6Jl8rTSsM72dz/ZzZFjLbynblE3tPIFA2fYpVEoj6eMt2A==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-arm64.tar.gz";
-        hash = "sha512-9N9TMuBZQeyhZ608DLeV+i8TNf9tRvO3V7VhZIHnDPqwigtxiQLu9yMrCC9wpUxoRuGgi3FnMw/dms23Z2FXNQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-arm64.tar.gz";
+        hash = "sha512-/+jfJ6h60avjkzOuliXVO/1BsZM99k2W55Vy3J50F2N5rCQZ+YnjK1QRe/hNsewTqI91e62Hh9wRJQGzpjFNsw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-x64.tar.gz";
-        hash = "sha512-nb5VcQGr1FoUE5bHApOYRRwzQU7diZQQw4hIxArCaLYT7vlzsBAq+Cw3bse59dicY7Acm8FavFnMOVmA+wxQwg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-x64.tar.gz";
+        hash = "sha512-ttBC1L16mjX2NkjjPh0LOTeNWb1IjTBrkob2o+SP9gW0vQiQLj5N0jrkiccSLStdGBB3VYEkpj6Yw7A6VrJNIQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-osx-arm64.tar.gz";
-        hash = "sha512-sG4QNAKSh2Lzd+VPiCSbdW/QkSGys9gNlGUoFe9J1fLkeSL+/AVV+VStmxo3uohoCJbga8dGtXkQvlo0LBsnTg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-arm64.tar.gz";
+        hash = "sha512-bIl44KjySgS2mlOf4p7fDGjjJH5G4kr7SSDuR54s4SVrF/3wYm+INbnHQ3hMCLQOyyWr3Y3Un8mdBA2vHdtN4g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-osx-x64.tar.gz";
-        hash = "sha512-Z12otEn0c+VNwNEEZTaCoG/33S82iqbM+40fv2DChKGsM1Fx5y+exrTZR2zWWoUXnJYFfqwwDRBwtIAsufG3CQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-x64.tar.gz";
+        hash = "sha512-jpyINcTR7Y4wRfGgDlgxsCj7CQFh0ay+tuiyaILLeD/xirBPR4E0v1G1OPK+y7+ZlzfBjxfFaO83+5SpGgPWpQ==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-arm64.tar.gz";
-        hash = "sha512-6yp77jsQ4zuC4GvM63vAePgyaAYQQs2fIJDy8F4DqAoaD6nJyFCNv/oxl5PMJoOFric1h8+23LQZ4sXR9gRUIg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-arm64.tar.gz";
+        hash = "sha512-SUzOHXWKOn4o8gFAWNZ+BfhBcd+tOfZIEDCYlkRoxccnNugm6IEFBW9bJrq8wcq9HRRR39qRq6TwnG1FpuarnA==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-x64.tar.gz";
-        hash = "sha512-Z/h12913Bt+K9kdeaQtQy+wPIXu04jitHj2rQ5YZUdqw0V2AVIEKacQFMp0VbRmJlhWc74amYJyBc/jsIMnsoQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-x64.tar.gz";
+        hash = "sha512-m+7yiZjFDqoBH0JB/3HIxFDHaoVW7aCE0fmFfePWtdmxNhRKPhqYufmz4eL+ULBv/0wvO0Egh4CoAECIWQhFkQ==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-x86.tar.gz";
-        hash = "sha512-uessjkj1HiGNmszP/+w1rAEk6gPKrtiDgrdT/3CjMtbdgr8vDjzn3Jnxk9unt5i16YjGLw00YaGmkYE8vj13jw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-x86.tar.gz";
+        hash = "sha512-X4+zKm8QxVUi7N4Qy6DkOEaAB6IP+ebXe93q4IswX6MwEACA5FN2hRW4vSHtWAXlsCbJGDiNVykFKHgfkfHmvg==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
