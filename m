From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] dotnetCorePackages.sdk_8_0: 8.0.425 -> 8.0.426
Date: Wed, 28 Oct 2026 16:14:06 +0000
Message-ID: <580113.patch.16b5bf5d0258@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/16b5bf5d02581a3d3a31db42554e88caa77346eb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d74e53bf88c5b3a33f3c1729fa7d12410c9bbba7)
---
 .../compilers/dotnet/8.0/bootstrap-sdk.nix    | 108 ++--
 .../compilers/dotnet/8.0/deps.json            |  36 +-
 .../compilers/dotnet/8.0/release-info.json    |   6 +-
 .../compilers/dotnet/8.0/release.json         |  12 +-
 .../compilers/dotnet/8.0/releases.nix         | 586 +++++++++---------
 5 files changed, 374 insertions(+), 374 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
index 1defaec09b8d..9b7d81c37fd0 100644
--- a/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "8.0.30";
-      hash = "sha512-q8cwD52JNMGzYXGT3KLES6Aoi77QM8DfgGoDeHeJAhmsXcWxyMb0m4ultGeU0QeG7pO4meD9pr/M7ieUF7Il+w==";
+      version = "8.0.31";
+      hash = "sha512-IJZNYlvt7fSK2NBdHV03ethT05+zls4Z3IpfdHCL6NqkZwSp2jwwHUzSmPFMOC//e5XKxoYDPlDNI49pPg6IvQ==";
     })
   ];
 
@@ -20,29 +20,29 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "8.0.30";
-        hash = "sha512-giIGc4EddjzwUeVxDF9R3l0e9BqihQcNS3uaESuaRAEwSd/pWLcKIow6dCV+9DklHfgVe2Fj2/uWooY3wHcLtA==";
+        version = "8.0.31";
+        hash = "sha512-eZyl+7Lc6iAQMLugc3aoGCHIQHNPhp/z7Y3KjDBVxM2Xrn2oV6lOAcuIsqCZYMl3cLwvPQCTcZR6u0eprk2MZA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "8.0.30";
-        hash = "sha512-7wEFGLYyv95NbsSKsLSsQhNyF29+5ggm9+p1HmIOrkO6B8JdG99xjPJSzfq/I+WxnhWGDLLXMp3LadXJ5OgYHA==";
+        version = "8.0.31";
+        hash = "sha512-sVXSUEY4xKRqemHAFL17RZvQvjASKX106kzYi5RUYi8Rc1Gu8LLwc/mfKLAJdmxbIzyek+kf0ERGeuVUNPaCUQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "8.0.30";
-        hash = "sha512-GEKeIsSa5XzAgp3zyZ1/dQUFDgikZv7Vz3l7311EagUWLk+6B65QTVUkSUcvTCOIat+k6IgNge88i6i1v1iW7A==";
+        version = "8.0.31";
+        hash = "sha512-iLmipFPaSmkTlFuuXzK9VxZ1R3aL77y1QIJ8h4fII02faWmO1keb6Zul7lFSRVAi9Zh2jFBiezYXQnrJbxWAnA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "8.0.30";
-        hash = "sha512-gFFY4/EWhOAd/MfSr6gnvdCQzmHWjfrpWKITm3Jnn1ISbzx3oG+wcyNar5+44IYGUXzhJQIQX4PKYHhjJd4PyQ==";
+        version = "8.0.31";
+        hash = "sha512-fiKe3j7r7m8ByBtUt/vL0HfUwHsYGxnNXmDDW+DgC+UAItw8tKULBQ80fjxV8XC7rrJIBLrFzDCylkrK0GYYdw==";
       })
     ];
   };
@@ -51,119 +51,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "8.0.30";
-        hash = "sha512-+1q8/7kOxkAU6oqjqzNAgzDsZzNlPx0+ZjyVxfA07C0yRwkqsFEfiY0Ij9SO24wzwpdmL5axnIPcYKw0pFmtFg==";
+        version = "8.0.31";
+        hash = "sha512-7Gq7oIx+qc9M6Om1fGuJUPb1crlZ6YXx8dKYSG1Ly7WB3UbqV0CnyH7VA1s64Dx00QVHTsOIBWPnBhqub+6eGA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "8.0.30";
-        hash = "sha512-U4SArfVr2vpaLpEuja9yD1I+XS/EYT2Ul+1lsHHsS3FiyPZBhr6bmPcuL+Iq7B2z8lRL9+ETbs3Sv+hVWnf2pA==";
+        version = "8.0.31";
+        hash = "sha512-CECd0hR9BAtAvvLV7fluqpx/TvIu2rcY7LGx6OZ5/ns66n5Tbz5yDSTrKR+C15ExIpz9D/zg4TnZwOqauQm5NQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "8.0.30";
-        hash = "sha512-EGbBpn5sIpYS78lxFdVJW69fhWF8VRPczAC2QwHgG8dUkYYKvdRQh3Z3LlbW3YH5Ll/ETxHCjmor8BvV7LYGIA==";
+        version = "8.0.31";
+        hash = "sha512-dJzphqP88n9+LwzDYLKU5x3JdzgPIu47g4WV5eGTd/H6Zfc9mlb1/58azGjUrTX33+SLFtCzGm0fmd+KnliP1g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "8.0.30";
-        hash = "sha512-PJmkb5Cx3frq83VHon27yqjZ8izkQD26pdt1ERU3ZYjevU0qg3+COFFXPEDqkX7Fj4x3C6Am5NpRjc4B2XpjVA==";
+        version = "8.0.31";
+        hash = "sha512-x8+6KJjRkEDmhWeBzEA7wRLS0z4Bn4uvsTs8XZ6EcLWCbpHe2ezqc8yj28rLk3AbTaoAIaYeB356x6k9F3Si8g==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "8.0.30";
-        hash = "sha512-pM6sXh7YZyRmcCMg3EW+q4CIBowX6KR9u/GgzF5Md2Hghgv/EKuev7CFuwkLb10tP9O0shD4HT+7vCyJ6ahdeA==";
+        version = "8.0.31";
+        hash = "sha512-ekZeYPRF4trWaZkh2RgJeu4UC1OcV+Y9qToL8vNi++dzuGKdM+QdkiKMt02AU9mmTtfKAKyDKJWQXyf7vHNSLA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "8.0.30";
-        hash = "sha512-pIJ+u67M51EmqXHTNQMNuRPKmp1eCwYebj+g36Tho7WWXYylvzwxAvTIOh4kYcuEj877DugspMEJWY+P9jJe4g==";
+        version = "8.0.31";
+        hash = "sha512-CgZTEIxVCMSSPkUaO2UGOPg+MOsFuMQKb4UGLLQ1tfOm8HTWUGAP5jLWMW6HfHaHbHnPJimH9b8q6fOHsVuLPw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "8.0.30";
-        hash = "sha512-Nq/xFyzEctcwBcRTFlllBZH3SwNn/HAmQFog+eyZjLJCKj9+Pu13v9wrzshb8Ijy4n/L8azFojct+FFKHWXqOA==";
+        version = "8.0.31";
+        hash = "sha512-T+uwK5AsaYQjQiE22L01GGDQFFxYlfDh1XQjBRRWH71D51ysCv66f2FB/wtQfNXFd4H0eH3x3AmXSiuXh2PVjw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "8.0.30";
-        hash = "sha512-iJ02Moq4r2AsNeO+Df7LgyTpUW4ZZdKR+JdaqhagG9EXJdxgY+ybjrlbxYje03ME3dM047/piDvyCsWqhF+70Q==";
+        version = "8.0.31";
+        hash = "sha512-KhnLtIs0PHDbkxz4WZZCaU8oIqDazGCwMGerZ4vyAXCnGVlbClVRGVFiXWEaeirtn2Zzqb67azRaOcchkkxkfA==";
       })
     ];
   };
 
 in
 rec {
-  release_8_0 = "8.0.30";
+  release_8_0 = "8.0.31";
 
   aspnetcore_8_0 = buildAspNetCore {
-    version = "8.0.30";
+    version = "8.0.31";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.30/aspnetcore-runtime-8.0.30-linux-arm64.tar.gz";
-        hash = "sha512-J52KuEthAsKfyWtZgIBegMZ5ojSr2+gEeqn1lUsmDdtwtK4Hk+LDeTNdIN+qbIa998i9fUQsjr48AtdbELyKTw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-arm64.tar.gz";
+        hash = "sha512-pocdAChg2MuSA2DJj2/bT6hHDTQTm4O5AK7VEsQSfn7SIdGdbh2Iuz9R8+U2nmgPXlF+XDUYmTWBKorXdPVcWg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.30/aspnetcore-runtime-8.0.30-linux-x64.tar.gz";
-        hash = "sha512-QV95Qg6fxGVGfMqyN/GLYJcQpxXr5DzTwFxpr5ddR0/dy+N+uDEWRHLeYHOYdCFsRR67+18fsEC0HpDkHcdyBg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-x64.tar.gz";
+        hash = "sha512-2HDJSNVGCZOYhnJeKdi5wjUnfp1jstd63vzzhWO2aTLEgPG5gPHxg+KyrBwJ/AZnMOoICt8RSO/dZUsVA+aewA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.30/aspnetcore-runtime-8.0.30-osx-arm64.tar.gz";
-        hash = "sha512-I8gV30XCIdVZvvbtPBrqdDktFMZaAuxtXDn4PrKGpqwMddyXoqry+q6qeEheXKZPVUNQ5PvzM0oUlNLfGqxpOQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-arm64.tar.gz";
+        hash = "sha512-hBUQPzGfSAW1tvRHsXiHuUc5fq79gggSBtvkxvXDbMM4psWUWjdzwpKA5yVhK77JNIT9AUszMNMqVWt+TLxL9w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.30/aspnetcore-runtime-8.0.30-osx-x64.tar.gz";
-        hash = "sha512-/iKmWM497LZ3Q5xg8nIfrdzROcMKZfEJ59lx0LOxo/RvPtMVZRdCgDLlrH2lVYQY8x27n4DWMF+j23mhTox3ug==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-x64.tar.gz";
+        hash = "sha512-ScS8Q+gJYPDDNMCJE9sPDXWR8wvemjsPw3bn5YYovFb7/U6Uc0Brm/5T2WcF9HPqwRLDqvLdha1NcJklBAuGuw==";
       };
     };
   };
 
   runtime_8_0 = buildNetRuntime {
-    version = "8.0.30";
+    version = "8.0.31";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.30/dotnet-runtime-8.0.30-linux-arm64.tar.gz";
-        hash = "sha512-uQD7WCLkSv/BENBrnF7Tcu0BSF8wexkAvOoL0am8FmoQmjWrdBMnZo2Dov6disCpShKpT0GIvS+OHK30BGl6oQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-arm64.tar.gz";
+        hash = "sha512-3cZrZek3fn84Bbp4oOyb6FffuW34ZjSd8r+WMxKTPGY+XbmL2EQ3idz2RXyo+BVARFCUbvh1YhF9Mmw6RCNGbA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.30/dotnet-runtime-8.0.30-linux-x64.tar.gz";
-        hash = "sha512-ZNkhp6ecMsWj9F9Uc+i1bUEYDE6kEgS/Dv0fG5JJwuUJ7iGTQWFxOPo0/3mn9sqFI8SnOimltmFt3qLkMgTWLA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-x64.tar.gz";
+        hash = "sha512-8za97FjVS/UNdKGzjvqC9ykNl2vS7Zi4RevLrELPDYzvUEaE/AiNSwX5hze5lr8zAuUr2cIwBd6ufGB4CyZS+w==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.30/dotnet-runtime-8.0.30-osx-arm64.tar.gz";
-        hash = "sha512-PT4d5PeVaa0io1m1qTW+m7romdD0Nb4xXmNga6pvbnxAnrbzZ77mSkK+1RnUpZ2XhoF2yVJqv6S9EcpMofkOPg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-arm64.tar.gz";
+        hash = "sha512-GWPSqzeY79wrMwNO9X1CUoSaBmojE85ipXTlVtGeXpga/hPJVF621ZQ3hJcj4cg1DxD4BovPpreigVoHJju4sw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.30/dotnet-runtime-8.0.30-osx-x64.tar.gz";
-        hash = "sha512-yLxbzP3jrXx8MBdptjkqw+jievkN7KxYHer9ORg9Gq2oVwGMXizzzibhlJ8OWFZSLQURLVAEDsAZUb3vzBlhlw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-x64.tar.gz";
+        hash = "sha512-10x0M+4x3SpdZnLvr+6yotQ/qEsZsdQeQSrK3+BKTNQEbN3VHA4QJ98KI/pgZYh+ASOlxlQN4ecxdI0hynW9tg==";
       };
     };
   };
 
   sdk_8_0_1xx = buildNetSdk {
-    version = "8.0.130";
+    version = "8.0.131";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.130/dotnet-sdk-8.0.130-linux-arm64.tar.gz";
-        hash = "sha512-KhB1RUVC2tHn8UxrptTLnA2BjMMvhZyFUJyBMDqJa7ihf+c8sIzPqWxTyEzP079kceKul0StOaOBJj5ALt016Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-arm64.tar.gz";
+        hash = "sha512-ROJjWPck6gsnuo1LflD7StssPTmNZherp46m4sD6p50cphk6lX1M2NInj9H4Me2ePfSuFozYf4bpP7ul1nvimg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.130/dotnet-sdk-8.0.130-linux-x64.tar.gz";
-        hash = "sha512-Tz7XARqST76dCTyrCH3v9e2bGfwN4CIhF/2nwTNGBcMYGLAf+9RFtp5Z8pT7TTOD/QD9GXAecUKst7yIubTsqw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-x64.tar.gz";
+        hash = "sha512-phgtPxNsUkSF2iSBVrJjAS66cBeaCEkTG1MxVIdw/BSaQjR/eGX9vU+BBXso+mjCOVqw6VSfLIomgxD0iiME6w==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.130/dotnet-sdk-8.0.130-osx-arm64.tar.gz";
-        hash = "sha512-/20lYxNbdvTKeHNSozxVC9P5A/R+dqTQxfGHErv2GwQMui+lHBpVDt6++JvBZdWfP7MBJPd2s9Wjt1LPpY5j+A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-arm64.tar.gz";
+        hash = "sha512-SUYa1MhX6L3qIDW80kIsrVtxWZofA7zc+e303lQ0gugooY9fDPC8Kehq6JtfI2GPpV5QtLMyff4IdirXNfuc8g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.130/dotnet-sdk-8.0.130-osx-x64.tar.gz";
-        hash = "sha512-cd5MtwFiQEB0691VkBIOBrGhXjHYGVxNzi/pAmfLzHJ4thtG6uAecG8F2UxRIMNhtEQ0sayS7t8I58Onp/z7LQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-x64.tar.gz";
+        hash = "sha512-hwzCOeAu+ZZ0WIRToRnLPtsSlUVOTo4ftUuMMJpHkpcD7W0u/YNL1508ePtwKidQcWIObDhp0N72xtKtpfm4dg==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/8.0/deps.json b/pkgs/development/compilers/dotnet/8.0/deps.json
index 2d21a2f30cbb..1b0d5d8bc193 100644
--- a/pkgs/development/compilers/dotnet/8.0/deps.json
+++ b/pkgs/development/compilers/dotnet/8.0/deps.json
@@ -7,38 +7,38 @@
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "b2f5bc829310fe315867e9e08721a923cec0d0942b91a3239877b9ebe159def6",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/8.0.30-servicing.26367.20/runtime.linux-arm64.microsoft.netcore.ilasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "sha256": "96c5b1e0b31a7827d0def5a57750bf365fb879e7f3dd97ca405ffab887698ff4",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.linux-arm64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "3041b7aade1de5ae27826c26dfa88d5fd3eba74da6f9f5e44398b7ecd7f033e4",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/8.0.30-servicing.26367.20/runtime.linux-arm64.microsoft.netcore.ildasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "sha256": "246536e888db94d7490250fccc0cc43a20a4d2f8eaa01177e39c3d5a98099418",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.linux-arm64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   },
   {
-    "hash": "sha256-u8LvGiR89xKxVj07aHB7GhIPQAKX5P/TRkLAeTpbIxs=",
+    "hash": "sha256-yZYo/CwWgs7/i+03rAyManG5bqcTrGzLqcsSjDF7fC4=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/8.0.30-servicing.26367.20/runtime.linux-x64.microsoft.netcore.ilasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.linux-x64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   },
   {
-    "hash": "sha256-f+gBWU5FUSPMGi/j7ppUzcqgR3qVBBUezy33YMz+3r8=",
+    "hash": "sha256-8QhXNEvaw0YiwZ3DEODvtnl80DdJTmD3L74AWAmOZpM=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/8.0.30-servicing.26367.20/runtime.linux-x64.microsoft.netcore.ildasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.linux-x64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "371b24f530a05dbb5582ae31cf46854c961b557689632d0230663089eecf0866",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/8.0.30-servicing.26367.20/runtime.osx-arm64.microsoft.netcore.ilasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "sha256": "ef213cc19cd0a0430a02cfdeb8499dd86c915de77a86d89b8304aa1f0d5308c4",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/8.0.31-servicing.26420.15/runtime.osx-arm64.microsoft.netcore.ilasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "72f644b70f64df28f00de9e462ebde0f1a812fe777436d27ae0323c639719fa2",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/8.0.30-servicing.26367.20/runtime.osx-arm64.microsoft.netcore.ildasm.8.0.30-servicing.26367.20.nupkg",
-    "version": "8.0.30-servicing.26367.20"
+    "sha256": "63ec9a094aba639dd6914c24b11af713a8d7113dd2804158e4e30bc524fc506a",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/8.0.31-servicing.26420.15/runtime.osx-arm64.microsoft.netcore.ildasm.8.0.31-servicing.26420.15.nupkg",
+    "version": "8.0.31-servicing.26420.15"
   }
 ]
diff --git a/pkgs/development/compilers/dotnet/8.0/release-info.json b/pkgs/development/compilers/dotnet/8.0/release-info.json
index e8e97be74b82..28a913fc724d 100644
--- a/pkgs/development/compilers/dotnet/8.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/8.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-sa3JRCuj3VZMdGMKQCp9JZh2GSeMfz1JzOj7ELSiwvU=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.8.0.130-servicing.26374.1.centos.9-x64.tar.gz",
-  "artifactsHash": "sha256-mQNxGdXahyT/af5+9L2J3vp/rwvk+Q8IQzgwZ0Y68p0="
+  "tarballHash": "sha256-5IigcTQVxHypO2yKGFyr+k+lj6y4Pg98MG479ehqsCE=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.8.0.131-servicing.26422.1.centos.9-x64.tar.gz",
+  "artifactsHash": "sha256-450mVoMpI68R0Aor0yoQMmq4Sg39IDB6hJHYrz+ecgw="
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/release.json b/pkgs/development/compilers/dotnet/8.0/release.json
index a628336a5c04..9357d13555f4 100644
--- a/pkgs/development/compilers/dotnet/8.0/release.json
+++ b/pkgs/development/compilers/dotnet/8.0/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "8.0.31",
+  "release": "8.0.32",
   "channel": "8.0",
-  "tag": "v8.0.131",
-  "sdkVersion": "8.0.131",
-  "runtimeVersion": "8.0.31",
-  "aspNetCoreVersion": "8.0.31",
+  "tag": "v8.0.132",
+  "sdkVersion": "8.0.132",
+  "runtimeVersion": "8.0.32",
+  "aspNetCoreVersion": "8.0.32",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "dcd1e156a1ad92b88633718b006de5e84c8a2253"
+  "sourceVersion": "56d2f304d0c8065ac4b8bf472e70905b6ce62f7d"
 }
diff --git a/pkgs/development/compilers/dotnet/8.0/releases.nix b/pkgs/development/compilers/dotnet/8.0/releases.nix
index fce2d7312155..350f4be90855 100644
--- a/pkgs/development/compilers/dotnet/8.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/8.0/releases.nix
@@ -11,43 +11,43 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "8.0.31";
-      hash = "sha512-2fPzTtGH1eqTOA3T2AJTTKprm8kNgwpdmuIMDaMPwmvZUdB/kdBMOe7IS74YzWVjhPpHNX2gG5klxG+Fyf//YA==";
+      version = "8.0.32";
+      hash = "sha512-+AuAmhSvO0r9AmdexlU+z6H+lPso7kZKb/98WPeQayL6i1Bc3Fai+JZ7k6rMOI576kdGDuKRYxguDm/Bdv3+gw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "8.0.31";
-      hash = "sha512-AcILaZrbx3YV1ThxriNyJziyYeJHbtO0J3jBnBU9gCSzZbwsO9hVXwEIyWZGjQ1rxtJZ4m0rH99CM5w44jUhkQ==";
+      version = "8.0.32";
+      hash = "sha512-faGZGdr2CoO/16EYlzbaUVN9NJmcMUnSG6rLs4mNQrnP8ee08u3gUCWReMZpPWqL17SaaeQsjaK7EqEm9YTICQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "8.0.31";
-      hash = "sha512-/lRLHYI1unTyWFmIbGgvqqiPEKH19Cw63ps5Q+rQd1ZndFpt3h47mpFanCkFh+hO/QkweEZNHEQxlgh0Zme/Jg==";
+      version = "8.0.32";
+      hash = "sha512-pilmN36NblR5jcrPE9RktFl037TKxJ5lO5QImP8oz67cF4vRSFxwS39sp2C1gJywyx02vOUt9UdtbRUz7S9H9Q==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHost";
-      version = "8.0.31";
-      hash = "sha512-c5Fqn1q2/devINXYtC9eVIR9EUbBKFiiC/+V4bCS3OO5qLzhgXRaRDZVgw7QYz4uWBOIPBGFC3b23xeuZs6o9A==";
+      version = "8.0.32";
+      hash = "sha512-aGtTa1Sodohy3lSuYpvvz3jkmFEjZt9bFCOhPMcf3lkgu7iAlsKq/8AV0Y1Vd7MyEd5cUVlK+Vfj++3wAxlfng==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostPolicy";
-      version = "8.0.31";
-      hash = "sha512-vPHLg+E0S7fKI0wAXmVP9Ry6NQvDhDV51Ic3+WkwX3s9V5aK8aKREbqI91XugOjJu0EfGFh6e9t9up88fYnkuQ==";
+      version = "8.0.32";
+      hash = "sha512-XKyHqn8rPieMlklHtZUkFBdR/jF/61AcLVhZ+YwuEVWij7p3WDcJNNnabjeGQMrqnekCkaH5QR5Owuv1ozn2Sg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetHostResolver";
-      version = "8.0.31";
-      hash = "sha512-swEHhPpIp7MZtZu570kkzrAv3JseY7AlVNFL3wU0RI7qj0ikY2955ALbh6QlUe2rFSbngtZ7t0HOjRmPPHPpOQ==";
+      version = "8.0.32";
+      hash = "sha512-PV51b46GIJXJsuf5KxnPk9rTZs6ZKWIw/otOdVg+4aUL50t1iFONawCy1omPIBvxQoEXggnShm3BhLQEy4+b2g==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "8.0.31";
-      hash = "sha512-7H0BBM+K+VCtlqU36EdCFg3BkWEAJU0ek2rHTDdc1AX0LzSd7XwZrxjz3ruRa/wci2v8V7F1wyMRNPiecQOVjA==";
+      version = "8.0.32";
+      hash = "sha512-m7VfisSYqbnCjK7ZKKRKP8xQ6YaEBiN49Tqq9tNt/N0d8hizvyrDUomQgduzmYsQfXeE2dXwD4AmSupjcxuy4A==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "8.0.31";
-      hash = "sha512-IJZNYlvt7fSK2NBdHV03ethT05+zls4Z3IpfdHCL6NqkZwSp2jwwHUzSmPFMOC//e5XKxoYDPlDNI49pPg6IvQ==";
+      version = "8.0.32";
+      hash = "sha512-XGRrJYyifzbnVaMlqxfYrABwXuL6w4+rRJPZyRTCDq8ej5Yy9gEoMNBoaqPEyUR4bgsXSbeLqjbj1u2n3crOog==";
     })
   ];
 
@@ -55,118 +55,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "8.0.31";
-        hash = "sha512-Ceu6BfK2dY+BX/gUaTcr2Z1aE5nyOqGDEL+qXVGD8W+sFVX9FDifTIQGksrzZDQZhDMze+050Cz1P3GFXsPCMA==";
+        version = "8.0.32";
+        hash = "sha512-daUQ6+bkfaOGd8SkgvZWoMqVcOp9VyOUwomBeU98mdckz0zDbLNKifw0CkOSM0WSynLna/XbQniJeKhEDclatQ==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-eZyl+7Lc6iAQMLugc3aoGCHIQHNPhp/z7Y3KjDBVxM2Xrn2oV6lOAcuIsqCZYMl3cLwvPQCTcZR6u0eprk2MZA==";
+        version = "8.0.32";
+        hash = "sha512-eFNiQbRSKApdyZZw6u3Cx6dSD9qDIxlCvrFhbqbXBihvXrBONrhHdNgyg9NltasTIZIq3uaaVY0r2qXuBc4opA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-ArhQXpG/KLj2nz189Ep5OdJTVVOWC5CCVYUGhdAz2cPgU2LDVJFwegD743EhwenQNs7OcY3eOexxiT69ZDtDkg==";
+        version = "8.0.32";
+        hash = "sha512-6sETB8xc2VF/Do/ESkTfBuNF7XWC/g7LIJMzL+hDRYJsqufRYznEoXK7aJbGn5oXBv5A/T3MgxCCIb8b6dOBIA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-sVXSUEY4xKRqemHAFL17RZvQvjASKX106kzYi5RUYi8Rc1Gu8LLwc/mfKLAJdmxbIzyek+kf0ERGeuVUNPaCUQ==";
+        version = "8.0.32";
+        hash = "sha512-jLmqB62vnojP15sYB9o32csCEm2+Um1WUfLECzjFRnennWnFQf3juz1dRwiKDiB3q8UmnoAhnDx7MxGy5hnBLA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-rZCv7ubU3caGyg6alMc35WT1CECDcX1WaOnsKjRTswHN4kR1eSexWx5b6r8zGw5aGriE1kUYfLZtujKvZpBx3w==";
+        version = "8.0.32";
+        hash = "sha512-ULX7ACeDY+kr/2Hq6EDPhsxvGXnFY2d13FESgC2maVxi4YU3xlcdCW+8BaPfR1VCZ47wKW/f/qZb4ytYoDFtWw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "8.0.31";
-        hash = "sha512-SV6taap1UKAlJrFXpFOG2IL8PhsjZsAE+VfmQU79szhd0Pv3FOAyVEz8q11yN8irLnXygyovZDUiC+VJ69qKpQ==";
+        version = "8.0.32";
+        hash = "sha512-Qr6l5GUS81cOYZfG7ENkj/I6szPv4yMvBh9MyvAwpW3Q0mEljI1t29j+7Ezl4KePnDjFAfIlTxCqtcqNC10H0Q==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "8.0.31";
-        hash = "sha512-Q8D5pvVg4wHipirEnHdtG4Sw3KyjwZp2cNsE0AbeOO4FJYe1aBYrveWlUdkswQHVmbU3Y4Srdw0jS0T7nb7NjQ==";
+        version = "8.0.32";
+        hash = "sha512-F7AxGbYV1GM3MtAcbWzA0OaFlP5/jEamogDIRrzVPXZ8qwMb/wvFpb++naZoo5Of0vq8p00+65eHKA3k1dsyVA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-PsCXJOyLCR56T2nw25bj7retQckU6lZr9aiODj5CH4H5Y+rOWuyEpmxW1I/F/aJCKGkEbs6kQ2wr4kNq5/35bA==";
+        version = "8.0.32";
+        hash = "sha512-AVkYt6bcYRR8qy+umqDgzzO88uu/cuzOHyP/qzlKoEQMBMxQ1fRhwg9HSwf1Yt3BNP9SR9va59qQC4cSD8NG+w==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "8.0.31";
-        hash = "sha512-2oJXVljol19ZHZaEF0dnNK/iaV/FmKSyChYvykHjFRxZpHJvU8R7xNVALV36GEeCcx5FO9J/qXUYyvucGRDxtQ==";
+        version = "8.0.32";
+        hash = "sha512-SjkgDa79NPthEDtRJ7uhhT8aGXi09vtpQjWZ8v1McLhIGknNfmgVxRaLKVOlPbJTytEIrDRDMamFS8y5nN81KQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-mssD0QbnqWAsnZruWkFQwJW+AGS/Ne1Ee57FANcah7VUgei9Eq1UCBoyEGcWYNMcf08EIZreNVu2gVqO3rTiPg==";
+        version = "8.0.32";
+        hash = "sha512-tVnEwIiQpdSeT5hH8eVhGAYXU5lZvxqtL5U7zxFW6/FRABMcdNK51gAzGL0P8sezib/3aiwRXHXOVDhn4ybY1Q==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-iLmipFPaSmkTlFuuXzK9VxZ1R3aL77y1QIJ8h4fII02faWmO1keb6Zul7lFSRVAi9Zh2jFBiezYXQnrJbxWAnA==";
+        version = "8.0.32";
+        hash = "sha512-0Z5OCSP7XEEq8kvOSMLHWlR8a1bWQwKvBpTPoKWrnynrAIgRn8QNr5Rw5QnPKPlJBgS+1f1Gdfd3OIy8rh1Sug==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-aMrNcfjUtvkCDNDLhZf/DgWwlLKZ6dglvVtOWD931H3I+L4bcmnoaz/Y5yDJH+6RnRJV4RWtH0QUjs+DWOrHbg==";
+        version = "8.0.32";
+        hash = "sha512-cPnrQw/XYyJLvUj1+Sr9zCNM9qWfb+//VRNYAzPmiQV7sTyjP0KTsMVycFEsFrRpsk8p4rPmincps6E6/twW6Q==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-fiKe3j7r7m8ByBtUt/vL0HfUwHsYGxnNXmDDW+DgC+UAItw8tKULBQ80fjxV8XC7rrJIBLrFzDCylkrK0GYYdw==";
+        version = "8.0.32";
+        hash = "sha512-Ch0+DJ7gugGcZ3kMFVEJCmuYx1/nq0MmmXVhc1LjSCJhTYUjsy7O+klB6bQp0zm/ZenmxnjII6VwuFZt9kp0NQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-jiWB/N3rZqQfwWDjZlhLHf7GcBpa+SLuUkMnQNENqIMl660L7Cum0uZ4GBIFq5zkmjY7A6j9+W9hy5tvm9uOeQ==";
+        version = "8.0.32";
+        hash = "sha512-7jUo12QBHMjc6m3O7sUuaZYlJ6p9fe5hU1fzRRVwJJQy1P7xgde3M0jo+1orBofB+VL63ypmMOcSs1/SD+xqmw==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "8.0.31";
-        hash = "sha512-QuC606mRrVZrVveGm583mysA+ArLX6y8FvrLpSiSrDibyse/whp/MzdvbWQr7TZkP9SmF/jnmCSeDRWA8R1rig==";
+        version = "8.0.32";
+        hash = "sha512-qBgOCr1oIm2s1O8wq7SIOq6QljXt2i6qTgGmSWk0t7CR1lXdUessJ1C6u0QF0O3W7S+hRXiS3bf2i9MH3bHfVQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-aljDEbmPkDSsxY7NSURKVIOyMVKfcLMDn28Dqn/w84SCybL5qrcFB+nPdMz8irKG5EwHJ0h4Egqx3Cw3rIN8mA==";
+        version = "8.0.32";
+        hash = "sha512-G99O7q7UhDXAUa/wDdyCVmOKUjVses/8Upf+qJjlCnMBLDz7QQITlKa2gGJ1fO1o+n5opSkIA/89zbjrj0MKcg==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "8.0.31";
-        hash = "sha512-rIqSSGfQxPFhEdvH53B3RxaFZvr3k8vndLT9ctvk0gzfJIEEEiQKLgg1o0kmkg6KfYoQVLQaXRG9CYyuDFPvzg==";
+        version = "8.0.32";
+        hash = "sha512-w1WmIArP/Ng+CFONW02UYilp93JL1ftmPSK3HeqemMdynAfffX67aJlKVyCCLpjLNA4fy3lF5tiVYiGRhsQgdw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "8.0.31";
-        hash = "sha512-BoAdQ4Jl9AivFEEWM8/iPyGXzB4XFNfPP+AqriI53iW6qeVI/32RGRGP1dYx1eRF3PXoK/3CE+TdtnRZeB3eKA==";
+        version = "8.0.32";
+        hash = "sha512-e2OfUeZqV3DgXJSRherHOGxlDp4yCcdymKfZMr6VqRb7yfXlAb7Du2/kaiMxxTw50F1r0uQkPJULkbwkBbrhcA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "8.0.31";
-        hash = "sha512-4FnWH6jlKdt24kXkakGaZiEixdaozuq1J531eOqa93Z64c6nb43AxdjKB3fh1f3YA4HkC0a+8yJa+CefX9Ayhg==";
+        version = "8.0.32";
+        hash = "sha512-lpdxpIyE2L47TB9hut693j0w+0wv0MJtin4hWhzoF3+33+wh2HgUOBSrNNV2RyU8lbPybf/xp5/pLvfdR2DLSQ==";
       })
     ];
   };
@@ -175,566 +175,566 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "8.0.31";
-        hash = "sha512-Tdv7K3os7zltALxHk968UhOVvLr3Ve23HbvpvP0nqqIZracU1/6xA3DsNJ1m/Jg9jP/diPTUZlEtCcKwoanpyg==";
+        version = "8.0.32";
+        hash = "sha512-ZA79DFBoT7OD9VvY+7JBU5IL1XzGq7+jTlXKQfz5CWBpkE8C8HhglwmQySJsUcQtfjDNkQ2aZn7lPuJsgFQfDQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "8.0.31";
-        hash = "sha512-J2x8DspTn6MYGN1T1vFrLWaqG6aFJixLxeKrUlPV9FBaIdDAS6eftq8gl3RuQmWoJeEpBN2wYNXQVxnya6WJZw==";
+        version = "8.0.32";
+        hash = "sha512-sy1Y0IfTPLco+QY95DQu+fJXbQkozK78Y3F6FPq6SGPRUcqH6Xyl6nIsmz6/7UsGwinAwWNffJTb6pi/5CF8NA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "8.0.31";
-        hash = "sha512-on50IDiuNoi9C89xbZdPZ43i0uGA3XOFPWNem7v0bMh0Fl2kK9VsB3SBoDaa3cWHZn0zkRVdEYT6bVMw8K+YLQ==";
+        version = "8.0.32";
+        hash = "sha512-lp5J6kkZEMZHNvRepfL186Jz6ge2lCfsvvJI6l54LXHcl7u1Fg9fp3NqMwN6HmxODCNvpQPav3W2Kt8uA5xlfA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-wzSjr4jgKOhD3wBK0lJK5/UoE7oWnLdIdu5oCuybvrAC0ISYvOebu6loePqOA3vhOoVk69RhELG2BSmUQmcXrw==";
+        version = "8.0.32";
+        hash = "sha512-RjFLIkVAtDjdE3EfyvU0m26/uKYyedWa0ZJ4n8JBHTG2RVt9qJ9Dxo8XSMfTqLOq2i3EKSwQ5lWIwOuNF6owGQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-y7MBdCyOY3cm79/gL14ofP5X2mIuaA9sRX7jfacmOOX+Pfx4N1qxpntyEo/1JUOMdiWZDWPTBWqqMiF4pPfHTA==";
+        version = "8.0.32";
+        hash = "sha512-xDcpMIbo1dygN+/B/hfWSilzSTiEFiOmn7Zv9LzgflUGJOe1JgWJRny3vwHfRFKP3WTmUNzLcTgVaQJjfEnV/Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-7rRnI/bAXw1foT6jzqzEowqXF9kYPj2jFCeLnOICGO4LzhSSh5yFub3c6J5cqGqaebg6FGg4+DKSVkFdbnhRQA==";
+        version = "8.0.32";
+        hash = "sha512-G03ORRPbGZ+E7GL+SjGOFZpU2Hiiy8/ZFY6TLYsCE29qTz9R48s2dpDgKxrpeUiTVYJ7+u8gmflVFQrUtRZziw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-P/l9zTi2Li8jxPuj6nnrUXUq463RP+W4xUKdBHpJEIcIjStNrGOhyMdzdpmBcDxK6Lo/jpJeBKa4zjc545k2ew==";
+        version = "8.0.32";
+        hash = "sha512-pn8mRpxXDtYPWs9vJewNgd2yPEOdbzz0uA4QMpUHAFhfELZYgDRcDC01SVySnbO66Gxd34ypSj8yNybGGEk6qg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm";
-        version = "8.0.31";
-        hash = "sha512-sB40FudA3gZ7zDU+H3GrdRP8eW4oo6QXrwGRtL35feamYP8/qDPq/+AEr08qiKjrd5izXiH9ywOfFx86Zp4iKA==";
+        version = "8.0.32";
+        hash = "sha512-fDgheX4OZT8VT7adBqe+AV1xchBZIrRzApC3v125rg1f01P7gr1OFQ5UtmNBFnD9O+/Plk28ofntRe1YJ4Wa1w==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-7Gq7oIx+qc9M6Om1fGuJUPb1crlZ6YXx8dKYSG1Ly7WB3UbqV0CnyH7VA1s64Dx00QVHTsOIBWPnBhqub+6eGA==";
+        version = "8.0.32";
+        hash = "sha512-c2gRtqH74W+bFuJxPK7cKFnX2mQ8dKMNIE8dN6omVTaezf7BRzeU4PnMsHj45bkNy585Rnc9ffAR/+49vCkjgA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-pkzoJx5uBEsOsSb2hmEmRf1CwME5+Qeut2ZT/Z2jotCGBp1fZsEgP9fe82+QTwHDyPxr3Y5aHvcSDpgd7qILJQ==";
+        version = "8.0.32";
+        hash = "sha512-VyeI5EJ+0m3dklHXYkQx6iRr3mJIshLDv78Vrz59uega76s+83yumpuN1Q+hVTLByx8uh6/uh75v4D5emTDovg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-CECd0hR9BAtAvvLV7fluqpx/TvIu2rcY7LGx6OZ5/ns66n5Tbz5yDSTrKR+C15ExIpz9D/zg4TnZwOqauQm5NQ==";
+        version = "8.0.32";
+        hash = "sha512-xEA8rqX30Jlefr5fJ9dcqlxmI8+0up0Z8n5dblicDqviH5WJLg2ZK3YcXvJb+/1MPZ7srqKUy3HXChBoYcl9hg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-BfK9tJN8hOISk5rRIjpGm97pUsC5qkgyd4OiS1wZZSDel87BoIeCN9RvlK7A6gimh9ZfjskxnxPAuda6GSDt+w==";
+        version = "8.0.32";
+        hash = "sha512-ZPbXOo0XwYptAUYfT77ATAbHPFj8bQYZ9MzoDLjlYv5g9u7don7o+Sx2mo/tF6vsqd24iGK67yzghx0i1kol4Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-LeAvPQ8Og9J8GnLbLXI8n7zGWDmlBr+rKLAJm7gj/C2tbdaGLF3iRanv0roskHGyfK/2A6RfqRTVKqqf5r6sFw==";
+        version = "8.0.32";
+        hash = "sha512-Ne2s0Asx6V8W3W+AV1Nv+nRmS4Rw1nX3zK0Iw8SVaf3INz6I1HuUy44jbSxP9q5O6IpeGA68Bgsq7O9GYQQ2qw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-Oo0k7LksPOt54XY23kBMeprx2Plney2glU9stXoztfpI6YJnGegwseAy+BBx9BnSwfg5ml4fyB3hD/YzaCnS8g==";
+        version = "8.0.32";
+        hash = "sha512-btCCZWCsuDruO/MmYmBOs0qRsGUqDYQeEl7QEPGzFy6o0SCJUYSClX0OFLuiXcB4kwCadYK4A0xZE/qSIKpWig==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-SrlxsLqTwuHJdZdLum93wzbsvL/XwJ/BvSNFA6qViyViSYqABnKuzAdARn2CSA1vcqViix34EmAxDK/MpzT7aw==";
+        version = "8.0.32";
+        hash = "sha512-yd+qbgQYUGcPvCfxMRQBLKuNH+W7aGM8OsNbCgxMxSl2X30ixk+R9BsvS0pcRNaGSqPG13vFcbZWOndVff2Qeg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm64";
-        version = "8.0.31";
-        hash = "sha512-zNttVOcOSMCvueNhOsfMT98TpXtS7L594wm/FBkbIzMBXaF5HgTfYZSTGzswFvq/TECW4WxAmPxsMhNBGLJIkQ==";
+        version = "8.0.32";
+        hash = "sha512-XjO4qNaHPMTVxJQc8moohUNPm6ZmCPcW1+7y/tYawXmIzyRDO/wkpIS5LXd+57Nqlfb6X8lnYx9EayKshx4/sQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-dJzphqP88n9+LwzDYLKU5x3JdzgPIu47g4WV5eGTd/H6Zfc9mlb1/58azGjUrTX33+SLFtCzGm0fmd+KnliP1g==";
+        version = "8.0.32";
+        hash = "sha512-WgaczMBRf8SjOn6kBQ2riAuBrwZ4CM2FuAI8/EGQGzixBM+jeVvAamuki0e97/1DkzZh2Ecn4ox2YppNRLg7zw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-P9NgqkMqQCETcC7kUUgSWK41ikMTC6fzdn9W3H1QpO83hVP1S+yjoEsoKsZMl5+LmoDlZQV1iMTyAE4Frq9y6Q==";
+        version = "8.0.32";
+        hash = "sha512-xM5QmPKpgWNGi8rvaqTQJVTncxiYDcHg5ByjgvLt3aScd2AbB2o1ko48/qU/u7XpPSDygOWQNHSpRSz58O7T3A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-x8+6KJjRkEDmhWeBzEA7wRLS0z4Bn4uvsTs8XZ6EcLWCbpHe2ezqc8yj28rLk3AbTaoAIaYeB356x6k9F3Si8g==";
+        version = "8.0.32";
+        hash = "sha512-kPAbaMfIH0Q7ATLtkHEjIgrfS+JyshzVK1W1mDm47wbM3r0TW2Xripasb24F0EC0dqMSKU5CkG5ffmhbQY8vcQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-kD9/hA7P24J4DzsMCA749ROZt1FBEXP29Tc4C+L6R7ZH6afcdb2ZHgbr+oD3GssMixvVGCmkNzMbsVGOTNXENA==";
+        version = "8.0.32";
+        hash = "sha512-4/wpNL6/em9hZRI5tbZEuVDvrjq5r4vsy3ft/Rl5RJtXmit0WChHmth+xEQkkTjvWx9yigBz7kUoGBR2XOahAA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-aA17iwdaMdsBj/K1UguM/clNFWpcj3zfmUvPxDYy1wDGsMSKsrrvlem/JWrXRSSQQ28ryvCyViTYVR2S94+ZvA==";
+        version = "8.0.32";
+        hash = "sha512-GNNIc5mJgo2luX6PxkEr3C2WL3UpyjLpNwV5CFgIhOpX1Riao8wUarb8dvUtzmJxWlY9Mq+6SEAQB7CMFdDLuA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-mAJzNiAYBDVUrmwyRVdgsKKlUwOhOBGj4bdR20/tUCVumS/d4CP5J52kmRDIEqBeawAyyqMHID0N610Cu68Ijg==";
+        version = "8.0.32";
+        hash = "sha512-1Xx7DgF3YpQ+oafv5qZjKpe4PFyH9x/bARrBpIa7lm4Is9q9IfovktDULp1zCEO3CEYfEsf2K/WkEMzfBp1lCg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-MA9u3sD+nIgtklIg9XBJHLtMVhVcVE4MEYPZB8FJPDMJXWMA7hHLdMdpQ3LoxKiU30jlEFZAvpqchR6WgR8tTg==";
+        version = "8.0.32";
+        hash = "sha512-ls8oN1qxZhHNxtVDY+LWtRjqcidNVbiB0Hjc0bw/5VVVyntU2WuxRZh8MFGCc7H0WH5YDQXNfVsX+16aQIy25w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-x64";
-        version = "8.0.31";
-        hash = "sha512-LBCDylZbmxE+Xe8fnZ2n4oMjmXOLt0n9vOFWJPnXCoea/6ZrpaZ8oZ19Mp9aLBlyHrt9GX/RVF3q3RzhLGlO8A==";
+        version = "8.0.32";
+        hash = "sha512-uP6syMW8GQDYOLY8LKSUe7fG0ggIxY57TKgn7cWFi+D48QT0D0yFJR69I3f7pwSH48tca+ZEPg+k0/zQLZbluw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "8.0.31";
-        hash = "sha512-q9lywWH8oraqDIya6WUtrqk0RCTVeH8zdRfQ6JUG36saK4k69OqY4GlAV0aBIQ1aPG6lRcdiV1uyfZKRJbuW1Q==";
+        version = "8.0.32";
+        hash = "sha512-P4YffxKasq6bF6/fCiVtjwvIAwTfqgM4krR/tAw23G0ad+lP0XziJUyR+vt+9W9vzO7hqL0R59GgxWQE7k9T8w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "8.0.31";
-        hash = "sha512-b/n5jX6Y+7+2plf6Ok85FOgjM2Wyps3wpKBfyjRrkskXCoUvHbuoS2hwDp9f7VfUAjflJRKtwFBqjBzsUYNgcg==";
+        version = "8.0.32";
+        hash = "sha512-bCaMVH1zTaObUT/YWTZcwB2DKsns3MtPWicptXMFyB3Qj6Wj+0FLOkshyu8zOslCqsxvMBNJoOcle9OMi70qFg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "8.0.31";
-        hash = "sha512-X8F/awDfdiEfH3pL3ZLTaygAvmR8pAuLZsHL5wgR9WwLeo4pgPOBUoy4EuxYHPOtEU3kIDo6TJ9uValYD5p1wg==";
+        version = "8.0.32";
+        hash = "sha512-1cl7WPE/atwH0o6m7T36/a3HI3vq4mZC46umcIeiEmK2V+zS5DIBU2KsjAs3c5FCXb2RyVSh+kVk5V7c8LZ3Eg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-rwAY5Ho6unI8SaMJdWwhecb0tENEU7HDMg2ouievfNjXQsTlqf1yv7Tscit9iztog4Byf38+INOSXcMqz4TkQg==";
+        version = "8.0.32";
+        hash = "sha512-NEDtU6ovD43rmo99DZtb37QLYHdKyTQQvpR96k3Fv42klW4qcv3SYVCa3DUdbdH6ZlVgVz4lOGZ6c5zmwvL6vQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-VPk3cgJgLvvWk5jEHkh6r9Zp+1PwDe/8D8szXyItz6qPOIkU/g1d4qTA0kvuEF83rcmXSYocj05+fp3WvGMa3g==";
+        version = "8.0.32";
+        hash = "sha512-B3ku0KqSVb7Usi629yRJY7HWKKwd/j81Eyxu7DdvdkAEWKK34LpEk4HymPS/HWb5A2CPBwGnjPFEIwvqOMCOQA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-ro7C5CA/0yqJkwaLObeNHp0q5qQtjDRXI7NGCRqXgIO4WESJXRBjjb7GLvJtwW312OZ4zDWtYY6j9fh0EdJJog==";
+        version = "8.0.32";
+        hash = "sha512-LkUJmIRUfCRLq9y+w/eW8UTZJFTj53Pnqrw70GuLG7z3FQ5z8OIgWqPl5vHpX1/XZunUfPmhEO1S1pSF4F7pmg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-6yteCUOQJ4EDoZm1wMttasgqlAC5zKo7R89SBXDpbxwi2w4CHVPAvIjUM7i8Oro0kET1vI8gD7hgixBmOq+GvQ==";
+        version = "8.0.32";
+        hash = "sha512-quiMFi2X2kaIdZoB3RoqvCxsjXym3n1UIase9ijF94IPf72GuqChUDqbx8zIyWrNqCLPs4s8P7KUg2hCDdgt0A==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.31";
-        hash = "sha512-21l8VW4+ID72R/tjSAsIAjT+o/AFVnL1woJcetB9adG/9y8/wQ9WlKBJ+KLr+Z2ZIXqaJcEZRi7yoTxXJo0T4A==";
+        version = "8.0.32";
+        hash = "sha512-bgas/jkycn+jEGP0fPytjk/HCeBE9yYWhLFW2W2RXJYb3uFz0BZpicIHy1pjaEQxXKSdMoeiwHRHOcRUKJtAyQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "8.0.31";
-        hash = "sha512-2Up6xQTmjqTrVou0OAFHOdios9h5Uh5MsfC3TxDhzsyk3SH8NbpFo9llgu11ZNnNvU5LLfGPvycX7FmSqpv72w==";
+        version = "8.0.32";
+        hash = "sha512-uj8M6n7e/2UP47Xnr45pw2ryGb0OIrJ8PTAr+epTXT2tB8F4sehA2vfTlIrlsU9fHLwB9rKQkUxdnm+j2D5xIw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "8.0.31";
-        hash = "sha512-k+CTL2I5p8fE0LbPNjObEj27rL/1/DPAS6MtKHhhUEPi6EnJegvpu6lK5tNeMi2QNba9CuevfqScoiEEXFhosQ==";
+        version = "8.0.32";
+        hash = "sha512-Wq3Ip+QR+0ujFoZXuvt8vBsf5PkaIkUne0Nt0KYBwGLvDpqWQzCGu5/s2s0eoVjE9bGqEyJ7YiAlj3jKAFT+Ow==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-guh2pusWMOrrTRTvcTOPy9zS8LrjGlD5cz6G0vlDKUvss/Hc3/cLKtlPjUsVNlh0jMCXuJKoen49cHy+Vfw4jA==";
+        version = "8.0.32";
+        hash = "sha512-PiK1EFLJTxhx66PUNY0T+b8FAdpd2sczuWCOAZWzQysHfhumukW8YLmORVAJi7jt9ois/6f8Vg33t4xtoCXUVQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-uvK0WJm4SQYc5zpmxWxRLJxo5oUeK/clLrjgp74tmmS3jrkXN0f0tv07quqejnndPAC9ZxzGxn7WFIVW0z3zzg==";
+        version = "8.0.32";
+        hash = "sha512-+xFYLFOU2xCYXjNw2Cv9iCfHOAuZRxdUk8ZfBTZZdAIAdNt1iCHlzNSz430PwFntTO7ZB7LNyp3THzRbfILIcg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-Luu0GuCDNSlRcwZ2KOXmsA0GoBcOk1wkNHWlKFmw8WWxmcBO4k9erOfAWDURtsUk8K5Um/NjZ9JIIL4YP7gv0Q==";
+        version = "8.0.32";
+        hash = "sha512-EpaSn6BMEr7PMmqhpnN/26TWyKb7Mo+NNkLukjKG9UcVAaitah0coHMPS0E9Me+gPwYNnjCQzIxRaN2Dw+cJOg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-lA3xhGkn6T1uYxcRXCFhLjzgHMMRhVzFyC4fcrDLFOQUi82XaU5GfYcIZvbimHfeYStNMXiACRFAz9Epy1RnvQ==";
+        version = "8.0.32";
+        hash = "sha512-EHi2yVz6bGYSMbmv7eWhUkWlZtyeBWQ7wJ+uHMywg+a37cl036xoKA/CLAXja/aAGzcbmMsBtmZvD3NUQXDnTg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "8.0.31";
-        hash = "sha512-ZvnC23aP5GA8ggeS32C/aHN07Oxo2OS/rfCyYyS/vu5AVYx8o3Mi30pnla28GFHnBi13OhDLj7gwUKV8cWwaDg==";
+        version = "8.0.32";
+        hash = "sha512-q4z8NGbgXxgrueN539EIQ3r1qZwAxTvvflDpKT84BO0L9Jd22xwqINAiDsegPvV1ZcVPa49/y+MJC8Aeub+0lw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "8.0.31";
-        hash = "sha512-jhHu0OT8NNZaidFuXBkkwmHFRBZDV+hyJ7f/+YJ9hOsc4djqn8eWIq1IdX5SZhfSB2JBpz/hvBX9lqQT7WBsdg==";
+        version = "8.0.32";
+        hash = "sha512-EyS1BCY7Ey1fBgr58Ep+ZioJL+xM2Tqap81eQUr3jfDM2VPiLAflkjCVN1ix1Ul2IVGzQTvqLo9a6xPBn6pVRw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "8.0.31";
-        hash = "sha512-oL6MRD0kPnOddXX4uOCdHNT4GW7jLGrE9YaQpKBbRBjesifikMgi9FwrANLC0Xsd5Ag+MROHs9+HDeANlCQ03w==";
+        version = "8.0.32";
+        hash = "sha512-5nSljLWLgg9FLc4Bs5oqttqXjI4jFLyEPg4GLLl9Y0rhW7aSw7bzqFQkiDGeIw8oB1y1W4OvGW0/9z8VJYcAWQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-wrvkkO5rTj+pea+GMbB0xz33MxPXrP/YPFEYEa8/O30gLS71XIm+FrDPWLgAhGd8YuvvDRcDM+SBiALfjXXddA==";
+        version = "8.0.32";
+        hash = "sha512-xKIUxFI9f8EH9wnt+JEZwPCNbtIQvxNBWUNJGHj1/MM1H0g1r2/7/uIBDr1voPnmAKeKNi4zHBiLBSar7zvOyw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-HDt1/BjtANh5rR62RGgiQ4R2DrBV5BzKt3+7F0mxC/mI9lOk4NrUUi+8A+cDKwDDETbzSTLqhOhT1DW3GDaZEA==";
+        version = "8.0.32";
+        hash = "sha512-KtGbOE0YppnwkgMcjYTgIvv4V14NUmiHlcxz8uPcHm+aFsIXYnIqUnkT1MgE9wYRjOxXIp3PGIb/E4tCEalnZQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-C+z2YEjvI5Cx/H4fdBgGqNivcNC+sv/65UEah4Hws/bWHAe8OJLYjxEMMk+hBgz/+VGacLA8XGshBP8CBCq/Ng==";
+        version = "8.0.32";
+        hash = "sha512-Dhnb10lL8AdoZF0YY6INxcmZEoAXCr1ZxFq+8EDkLOi/tynEgqi0Yf5dea0Kbf1/nSi4Girr2lgLdA8QWpNhxw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-PUCl16+8+1B55HxlEQsEOFrDRnPyIpf5/eSuwi7ZxmE5w+vhsFBe+d/tTDIHN7XI3phQc4kGClNqWixbmrtIbg==";
+        version = "8.0.32";
+        hash = "sha512-URWPybDs5eFnyMBJjJUXjwd+ZhNNGQCipjC9IlXwfa/omBd3fFNx0N29OhC1MxnhSbZ2IuMFa1cWNeHvr4hIaw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.linux-musl-x64";
-        version = "8.0.31";
-        hash = "sha512-hFD2XaJcQe1N5H8Zqpl2gJMTe6Cl/wrEFvU/K4ygdccWESWoRaABtXxDjLIVuzOXyzqAJ/9ATVpirT3pmwXgQQ==";
+        version = "8.0.32";
+        hash = "sha512-zCT/t7A1WkDqz3D224RgBtTxvU22TTADlEaakH64QUkwWc5c2FcUYNjs/Ofrmew3JBkb2BLMVxngtg5MNBon5w==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-ekZeYPRF4trWaZkh2RgJeu4UC1OcV+Y9qToL8vNi++dzuGKdM+QdkiKMt02AU9mmTtfKAKyDKJWQXyf7vHNSLA==";
+        version = "8.0.32";
+        hash = "sha512-/r3i06sUBBNp2YqCFaKMJxmvo+jPbR9l5vi29g4/+0orJKkd1U48Rode6FCUS/bTl1UFvzEm+IBfHR+2rf1Lhg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-VhloWsGR8/m6FY8IxyD7cSnuWjrGijEGQNojZsJN0a3r1aipOmIvLf0ricFdo/Wo3pBTcQPu3f6NHur9fZcG9A==";
+        version = "8.0.32";
+        hash = "sha512-rAWws/Wja7Sr0IsgLxCf7rol1oJO6IXSefDWV29hwbnI2sL+ILXqlfzFu+1RqnZHQQJyi6xizcUFsr24r31e+Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-CgZTEIxVCMSSPkUaO2UGOPg+MOsFuMQKb4UGLLQ1tfOm8HTWUGAP5jLWMW6HfHaHbHnPJimH9b8q6fOHsVuLPw==";
+        version = "8.0.32";
+        hash = "sha512-qAxrAUwnj6yl4g6sYydvPAZqIZmtTFqUYPYd6GYNZL9CbZo+gkY2BDq+3aoPdYxXqPbyiZq6QcW4lQn4oOZdSQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-9qkZyGW3mCaJAMUaKO/n/UgqeD+2o23n0luIZpW0YTeohMEBUmt2lRIo1vNW1OTTHDm/r8jL/i36nr65ba6ouQ==";
+        version = "8.0.32";
+        hash = "sha512-1FRSlU6W/ff2KowZXYbsT8Vbd2cmAZkpKDvV3uugbdY2MiWITaBG7Ib85je3gLgp6kwCtgwPK+asLv6p6RVhYg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-FMRBwjp4zfMC+CdHiXZ+5C1DK2oHCnB82ug84DhDueX3eX91EPU1UT248ZZeIkhZcPUMBLsQzkLlg4HNX/Hy5w==";
+        version = "8.0.32";
+        hash = "sha512-SiCXqJnfo2gLyYkeDd5ylcVGfG2g7PPug6jKvmgL7b+OAnsb1h3wPdCwtJlFSK3OBLY36OuWtDT/7GaKCQ/HUg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-FNB5NKoPBD8b9GHJhfSUUgqAF7uNTHEHO/ftHJQm4iWPAYWq3ta+vg8cU3PkG+FTPJJw50d6ypTAZ73RL1pc/w==";
+        version = "8.0.32";
+        hash = "sha512-ybL2aPz2T04znenc9sTL21VrwEU1BurWUSSuJX6CR6q4qwNlRVqIpRczNz9RNQA/eHmn4nWyW7d7gUFWWi0OwQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-e3aZHd//hzqDSRNXFSaB2PYKV67zKWuUCp2pOrwyw1yp0V8wncH5qnt+GH8jXflIn6bLktUsd0v6ZqRDKMqo4w==";
+        version = "8.0.32";
+        hash = "sha512-ZhOz6LS7ZV1zB58gHy0n9aQpEyYjOOlu8zAI6b1Ey1wmMf+i2l0ukKiysppYylH8wQHsyHOr6u9BFSREJfbSYw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-arm64";
-        version = "8.0.31";
-        hash = "sha512-X6qxRJWnfrrOJ8s+i1wHyOSJGalPeGI1SdwMq4YjYlJiKHeBJHENHcTum2deCijGqf5H+OFMNwVaN6FySPLzXQ==";
+        version = "8.0.32";
+        hash = "sha512-EBN09fgn6z7jvc4jyBXNQ2Bl19+L6kD9TgBETqDOai7sxxhgUPlU2St4i1KThMDWNpsWM5yi4IdGnKN4zyIdsA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-T+uwK5AsaYQjQiE22L01GGDQFFxYlfDh1XQjBRRWH71D51ysCv66f2FB/wtQfNXFd4H0eH3x3AmXSiuXh2PVjw==";
+        version = "8.0.32";
+        hash = "sha512-2xGAKEi5per7PC5CptHH/ZVNckI5gWHeKcYt2XPfHM6PKwWAt1wq3ouKhFMS1njkzCvfRYmMMkQqQoIVR7jpMA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-VAld7CRMZ3UZ0q5ujzUVaUR9c8lE7zRlriEkAeNlhZWzxSvL2hPDcBv4C1CzUxCqT8j9A9PljvfLuNu8jBW4Zw==";
+        version = "8.0.32";
+        hash = "sha512-Q8EOTBisV5NyWFwIdAtYFmoZJV3hm3J1KC1i3vum7h47cw8plXVP0FJ86Bz7oXhQYbb2t0ATXTfBKgUAsnpZHw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-KhnLtIs0PHDbkxz4WZZCaU8oIqDazGCwMGerZ4vyAXCnGVlbClVRGVFiXWEaeirtn2Zzqb67azRaOcchkkxkfA==";
+        version = "8.0.32";
+        hash = "sha512-pVBz1Ku+ZohMcQYD+E0zgb90gOODhdzWGd9DFTIAOAnGsLYgztjcP9Xks+R5iRCn3Mhfe36FKNao5nhxv46AaA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-6XvmIn8X6BvJtB7UdRbg0jpGDLL/nv2RhS4LgQMkuLFvyqpNbqbfZfWoiKf7PKorRTRxttKfuUkViBrPd1Oxmg==";
+        version = "8.0.32";
+        hash = "sha512-qoynj4GB6I52OHmhj6Kks4JDDne6Ep06Hnf7Ju1Ds5c0Zm0UOoeIV/zQCgry++olcTYNoZ8ZAmuExh5JAuESsQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-aGrQCgLNT8k25H3sajkLCwtmAmIS+ecT6BFaDDm9ifKl38Mv51/pd5JyA35YlhPzKLTrSxyG/jswJxJYG2TTFw==";
+        version = "8.0.32";
+        hash = "sha512-Hbk39s83OqUZ1iGGgOnnzc2ILgTl/zHosgmBHN/uFBFlyS0YytbYYD2FrqB+8qt/1NfEN+Enwt2kGc6AZTzRHA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-I2w1Ssa+meO/k6S/Q9QfIWkv8ShyIOUQru0YMoIF6XZM58gwkUhEORNpUrElki8bZCxcFJvS+1Nbw4klRttNQQ==";
+        version = "8.0.32";
+        hash = "sha512-Pl+f1RZh2JmpyxeEdXR88luIQLNMz7MK+xZCrr0sAJt6o435oREEqZe3PnMvZGu/K6xi8HElZtpJwTb4sH11dA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-qMmzE6trOGvpaKV9dZJIfeLYvSqaiojTsCdmCPqq5IHGQsZnvwkNapYxDXKJYUPaxe0Qzt/dqb/OF1pEk9Tl3g==";
+        version = "8.0.32";
+        hash = "sha512-Svx1qlLntiXHMxne/F44SS6imFYvoNaBaraDcHnUusXsIC2GiGrsA7GMRr4JcL1d97MCNOUNNZ/zsQsODPdIrw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.osx-x64";
-        version = "8.0.31";
-        hash = "sha512-uBnV3QwBqLxUHpJOGgX6Ich42nXWJYIKoKL9if45Dxi3lOjaw6wYK3hmax1WW9XECcRdsLWuZxAjfI6boKFIHA==";
+        version = "8.0.32";
+        hash = "sha512-GWXNHEkt+DAmG+g5JO9YIP/EgRZD2VAjj7cbGLZ/IYro65vGlMQonjNsCrPIYoXkBR9lsNrPuhUIzJEzjtiSdQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "8.0.31";
-        hash = "sha512-pahgSNmmBKtj9nbk6OxnRtfnxK16Ig5O/3zAeX6kRhIo6VWkulNNRGnltYNJrEwfJG2ABz0nQJVJM7Anl667Zw==";
+        version = "8.0.32";
+        hash = "sha512-ECchTlGknkCWS3o086XJhvZfs4MZxmvrDdgA/ZR0Iu4FE3nDydkrwb/iSIWzSi2Znm+mQ6Lj+qPFof6z1d8rJA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "8.0.31";
-        hash = "sha512-fAc5oTwyT4aj/7OAx7E4kuovYTE5h/K3gkO/p9HXy7zUwnKyuE+D5lJbNHaRSUWf2fL+qxcZBtVd83BZt25H/Q==";
+        version = "8.0.32";
+        hash = "sha512-r3U13yGQus9mwtForPkQtB5Ya/Xsu5tjeQEfmXKhFr/o/pDRO/OCsO6Ol+19mDlTIJIEesrKZ9BD0EsrY/Ba5w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "8.0.31";
-        hash = "sha512-6Os2X1xHCn0vmLoM0jfY7dAPZIy68hpb9wzZ5HHHtW7b531d46hBJqlAuw2QB+Jw4yaHUiMeWpx8DntnqtW6eA==";
+        version = "8.0.32";
+        hash = "sha512-U/ezGVfYQBPeKGS2Xdhiz7cD2e2oiXKE6+tyDoPVc0d5S8ulBdizlD/bAYVtaJs9dV2L623XzJICqI/oJtc5sA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-glgUiysu6fPj4oAGgY0bnd0nU04aUWxShpB5VDIAq7fpN+bc3zjMqI1eOhG/HScwNutP/dr+H4yJs9DWtoZXPA==";
+        version = "8.0.32";
+        hash = "sha512-0K1QtI1qBPr/GfSfswzwQHayGlOs9WyE9AImnAgUiw4Kl4Nb7Zf2E9mhybjlNp9UR686xrsHJT747PuG6oiDhw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-17PQ5NJnlctEBW9cHvrTkF4qNUu6L24Pa/obXi3nv3lKu0aUlI1PJBn3b4Sr2O01pxMVyLZHPL6/CyIxEyjLdQ==";
+        version = "8.0.32";
+        hash = "sha512-AcglPcDyXX7fOTPSVuWmEOR7BfML+kEt6X2aIjPTZu5lG4nNTyGfH87nGVB1dSBH3ODoXUyMFKbxoimzjE+NkA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-EwPzfa8XT3lBnfPw0QfnJCd9EyKdqmGPQDHhDBgAvO1XGVv9vEkq69ineLbfHHQET/WSWyBIF/SSyK/F00/uow==";
+        version = "8.0.32";
+        hash = "sha512-fc0qOLLJ/4n8cs3Su4HBvS2WYejxX2R8onc35MGQA7Xzm20C3z7D5CcbFjJoIetbOg5yBNUmwXAzGjAiyN/56g==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-WeeII0U/JTwXCfs9V0kaACda0gq/RooPOxuGNIBvHFCAaiN3Bdq1uvFAc43p053lhLbBlOY8s66N5Pqw9mrZ8Q==";
+        version = "8.0.32";
+        hash = "sha512-agCAxhOz24UzQKCaRd0lV/xdiSWd3lv+XyIuFjyaH5p+3NgBVz1EnXJ2hWEWmIMVxtZZM9Khztc9P7Ljskttdw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "8.0.31";
-        hash = "sha512-OciwKe2eIy36mGo5zlZYD8sdlFfNTt59HFcSMozlXR81hfyEGEhXneMV+DDsUxZtyQWaiZXy8LW6fm6hkKwozg==";
+        version = "8.0.32";
+        hash = "sha512-QIxokL8SmD8XwiTliivYnr6nEDynDw2H8U1VPagzLKiEflxQJ+/EMG6eMZOyvxxDPDyZnIncpoDu5S3IlwKAMw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "8.0.31";
-        hash = "sha512-IPNe2NmXJTyINuH3Iz3duX6iYVItUVMg9pWb5LI9SSKATUv4IdbfGVZ8fe9xwVDSiW+JHKmQaHJAOO9BM8iQZw==";
+        version = "8.0.32";
+        hash = "sha512-iCyhiBgeaTYZvkzN1r8VWKq4GQShsTRy0Hq3FWOtfqKiKj+JMPn0cWaZs2Kw6Cmi6irSs+1m8DgUIkGX+Giq1A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "8.0.31";
-        hash = "sha512-WLIPYktu7EaP95GOnR2l6C+sW6yB0K4GFEPQd6Sq9hWIpeP/RL6z/gMVRxjaCJ4UqqO15QR4FQRsd5nqzqltdw==";
+        version = "8.0.32";
+        hash = "sha512-I7aVEenFvsRc2xeTBu3iyy2SG9PmA+XQjIXt3SrdL+G+QP7dt/QJlTnqW13kMSSLPv8q/h+cxaGIEHP6ExUwDg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-aZ2/uJIeDPJ0tBM5YZXNYXaK/FzdbmJG8fwdd8qmFXyC6pk071IhTSqkMFDI9+FNbIX/PxQmowaiWvlAcc/p9g==";
+        version = "8.0.32";
+        hash = "sha512-hN2DaYiKH3O3/iyT0AU4nmcrk3xH5HvMj0X9LdFZ7Y76DJu4cZ0Fh2YyfvJb7/odHmzh9TMuzH/42Ion81zUag==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-mxHsX7/3K7c9l6ck94GMZwv5jvqcejwvtV6qNjH1dfu28L82X9NjDY26h1ei55eIiHw/o0qyffVaYSVuGgJK4w==";
+        version = "8.0.32";
+        hash = "sha512-7YIJW0O/mXocqkiCydjmjmrJH6uzJS5cpCkb3hpGNvUj2iQSGaJ+6zTWrAkQ8/30R0XVjfeXnaix/hFAE5d/pA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-GtJqfnZ5joTw7sPNygDDjL2TdyD0Baky7Z1yd3n+KQhGeaYSNoTVxK0X6K3QtrUUx8YpDvFv9e7Z44YI4u1VDQ==";
+        version = "8.0.32";
+        hash = "sha512-Qcd7ftHYuv4qlNCB5MBX9lhyv8mcZhK5A6bdsf+UQvMKLrCZwKA6j4kOQqzPhCaSvfzL0AmJ2a/lZO2lI30G3Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-LzbB8y+aOY7PAUScvkDH/OBzDX8XCFwyForWzjsmLcXBY+R9NYzKsaSpZ10SkWdTVjFwpsniNxm2inmu7Nbk3g==";
+        version = "8.0.32";
+        hash = "sha512-8MVP+snATONyVfpZrCe0LuB49dmO3jgLnyRnE+1jQ1zg3eO+PY9Yz1+1K+u584kL90EOeEt7n0cxG4je9fNFWg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x64";
-        version = "8.0.31";
-        hash = "sha512-xDyMNK7w2iwIVWna+hfwXWrsTyf631dn8/uCMd8Ds1wmrGOlRxe0a1trC8eb8xsJF06+sVOsiqVhfskga76LFA==";
+        version = "8.0.32";
+        hash = "sha512-B0EdUNiPJVhBfcbB5kiKsSdLuzSWDSeVjeFXn4JiF/ngTIq+Pzk2qgNdx0fUDKeKWO/CAON9S1GUgbGMH9/wzw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "8.0.31";
-        hash = "sha512-mQo9lLnaPgwr5oRJzrEGMd7pOaWiwZKNprkTyW7bGoso9+kOvl/zSP74CD4SNJ+dR+ILRupOQ/yGa1Z9MbcSzA==";
+        version = "8.0.32";
+        hash = "sha512-A8nxkj9GwmSjqhtv358ny7ZKB3IiAEY0l3Q79KyTgCzVwep43IqAb88BBGIc6zhKV5qIoHd2GftY/lMQwXS6qQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "8.0.31";
-        hash = "sha512-aW2nV+1BFhtf0FQkAHOD1aUyUYKQnI4ccUUWk2yTbPqRJ1fdDTklt4t78zWOyvS4PQTT2BnWc35cQm68+2OwyQ==";
+        version = "8.0.32";
+        hash = "sha512-bZuHLUf3Qo/M+Yhd0WsMH48aKD9z1yDXNOlXKK+AYSbcuZ9Wv2SawqHXHMi0gLZGVJrlQn1FDGwpjs5pkqxF7w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "8.0.31";
-        hash = "sha512-V2okRLo4jb8rDzNBlZ/Wj2wYYmmDLD7Pzy6SNU6LTSRl2XSbqPy6B1dQjZHknAGQf5+1Q5Y1GyVg6bInbYIU/g==";
+        version = "8.0.32";
+        hash = "sha512-EZwRJznAVYjr2EzsjSPFo3LtIJnPkD4JSwCRkugitcMpSMAl9JVXPT5Rq2qX3bPP+Cz/a6UoLx2FVie6ptNzzA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "8.0.31";
-        hash = "sha512-buoFnZhCprnBLvN05K+Nz5IxHDGQojwabYk7GvrwhY8lqox4kkhttonYci97Ia4c++rqcA7Jvs5wT74CVL/l8g==";
+        version = "8.0.32";
+        hash = "sha512-NcejywICODWcg4I3DhEYnpmx41ltm014rNRkxwA3QLaMS/UD3NYV23lxpg9bZSpp9ryugsAhpcW/146dFyRMJQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHost";
-        version = "8.0.31";
-        hash = "sha512-mM73q37Uad+zGvv8EkDIKgS1XXisLZRt/9Jb9ZEeNRy4/G/fe/zGXXlxOaS5DNXVOPkmbGlmj0wwuAH1n+uzUA==";
+        version = "8.0.32";
+        hash = "sha512-1Dlaw0JjbBUWI5dGPLsJsIOtwaA5mEzCxyeFu+4KLX3vP1WDoxHCdsNFcn7OtLBnP740JDfCGY3kKlsm3IGsCw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostPolicy";
-        version = "8.0.31";
-        hash = "sha512-JuHPuv8e6VhvSWbI3i+Rxw6y1aij+oawm1C00NBU5bm2qoEB0CxKCpkXJC36/WrJPEDFNK5PiX5D1ifAlGjCPg==";
+        version = "8.0.32";
+        hash = "sha512-laqD6Dqlg94QpEugHF8D2DOD+DcytwQLQ/sW8iXp0CRDsVSiOuzgL/yCZqaOXtCb/bndMVKcXG3ncmVPOdNrNg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostResolver";
-        version = "8.0.31";
-        hash = "sha512-JxR01i9Bbi1gSVd48ludQAba49fTXId2OjjCM7C/Ku8kEpdbd2IhSiUrJ7CmwmasbNUZ7+nTfWjDoPfiZZfaNQ==";
+        version = "8.0.32";
+        hash = "sha512-XkFTOC2rqh9ATaWBiE69lsFqrx0dYeh54t6RKa+BAjTKbDZBO/grwVMAYXSbKcxm6SrwbPIuhisb3Bj6UdisqA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.Mono.win-x86";
-        version = "8.0.31";
-        hash = "sha512-NarRLp49ZTq8Ieo6PqRwgtX5R1RfX7WfT5i9m0T/QWgda/VU47KeJF93W6YUsW+i/E1QHAJZ+EuQLVEQxjgYSQ==";
+        version = "8.0.32";
+        hash = "sha512-k94MjLyfkDlfSuDtvZFEK6tnBUtGsTgsBX1QL7wtJxs1ONBku+RzdDnVSyNM7md0srRUxLD45J7cAfotkJkawg==";
       })
     ];
   };
 
 in
 rec {
-  release_8_0 = "8.0.31";
+  release_8_0 = "8.0.32";
 
   aspnetcore_8_0 = buildAspNetCore {
-    version = "8.0.31";
+    version = "8.0.32";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-arm.tar.gz";
-        hash = "sha512-hCE876XlCNHyVOp9xlBSBQo7yfgIH16m7KEcX4HdjJH8q3os5du/Wl+fHXKqtT5iNShrAc+tonls2LFR5VA2OA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-arm.tar.gz";
+        hash = "sha512-h6cXHEOMJLgRh/9Rg2sfOuFarSZdCm04Qi6f9fF2YqgbXqrahTiy1hjzAwn0e1B5PKcsQverBnTuDKe9WLVy4w==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-arm64.tar.gz";
-        hash = "sha512-pocdAChg2MuSA2DJj2/bT6hHDTQTm4O5AK7VEsQSfn7SIdGdbh2Iuz9R8+U2nmgPXlF+XDUYmTWBKorXdPVcWg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-arm64.tar.gz";
+        hash = "sha512-j3aQAtcsMgpFZDjEUkm3wCeCjWCXOK7DqnRtTMluvnDtPXH6S4j320vOn1/ORCFdMWKVq8LZqorh4BI1PbKaQg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-x64.tar.gz";
-        hash = "sha512-2HDJSNVGCZOYhnJeKdi5wjUnfp1jstd63vzzhWO2aTLEgPG5gPHxg+KyrBwJ/AZnMOoICt8RSO/dZUsVA+aewA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-x64.tar.gz";
+        hash = "sha512-bb3P3kmzHn+B2/COGfTwXesvAQd5dDBrgHFGfeDQQAzXCc2DGtl4F/jf1P7ci3ZRIZSxI9E8/EkYzG9rbxVLhw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-musl-arm.tar.gz";
-        hash = "sha512-LLhl4HZD+lI/qajURIv36Ksy/iYoPviWQUE2BAPYaGPlRMPsHfRwd/pt5dLiZnxslwN2F/4mZyktZ7S3vtbHEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-arm.tar.gz";
+        hash = "sha512-2oVsO3cwlkK4LjmHduO2PCGq15Y5jkWKi8ePxxNBLtDH3h6T5MIxnR9Hq21AwBBRiHprCQ3o8UOV0qR9sjDoSw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-musl-arm64.tar.gz";
-        hash = "sha512-nITHUJEkHq200HKR6k/Bnn3hdRBG3kra2HELr+u4NcKxWjPh9kQSQuUea/NgfEKkThCCXrqj+5OClzgrdzk1AQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-arm64.tar.gz";
+        hash = "sha512-uqXvjfgE0751c8Boc0HpDCjrnz2rFFrADSnXWFsMq/NfQbUaY+XuejmDuveFKdnuTOzDjhZyL44w8NGGC2SzKQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-linux-musl-x64.tar.gz";
-        hash = "sha512-yftzHZSkhYhjePztjmThbpmfSWCJHfj+K7/Vht8GIABIuPQkj/TFvdNX7pPc7tTJslUdeONhN/rFYKskuc0Vlg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-linux-musl-x64.tar.gz";
+        hash = "sha512-75GPwVbujoOU6TSzGlUUgDzGu42j9bOrBWuGMpFdRIFwI06gdNP8bJzmTCEjQRAPgwdVUfRPnDUKkTs59caqzA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-arm64.tar.gz";
-        hash = "sha512-hBUQPzGfSAW1tvRHsXiHuUc5fq79gggSBtvkxvXDbMM4psWUWjdzwpKA5yVhK77JNIT9AUszMNMqVWt+TLxL9w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-osx-arm64.tar.gz";
+        hash = "sha512-PMDTL4k+yx91ZA4auRlphMnt/jYbuLrPDPEHclWykpz3IbfMSemk+ZPgnbntb2NkdiBWbsb4CbkJoQh/3XC4tg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.31/aspnetcore-runtime-8.0.31-osx-x64.tar.gz";
-        hash = "sha512-ScS8Q+gJYPDDNMCJE9sPDXWR8wvemjsPw3bn5YYovFb7/U6Uc0Brm/5T2WcF9HPqwRLDqvLdha1NcJklBAuGuw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.32/aspnetcore-runtime-8.0.32-osx-x64.tar.gz";
+        hash = "sha512-7ctc954Wpj1sHm9YtfGe5DSibowbSr2vxA/18M9oKo7nr5XCNXA7AZWawsFsO9l75s4qm2/LPGKHdIoPCOANGw==";
       };
     };
   };
 
   runtime_8_0 = buildNetRuntime {
-    version = "8.0.31";
+    version = "8.0.32";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-arm.tar.gz";
-        hash = "sha512-CpQNMyD0/FDVVUJXvlWw9LmlFKQoVx5CzF2PMqPedjYzALUgFLNvAh2PqqE9u/5YiTlZc7X6i0dqQgNvDD3ppw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-arm.tar.gz";
+        hash = "sha512-G+AxJBZKW7PqepPVaKMN7ZqpMUPa1GKSPbkR809O69vO2vC1Ot/yajXadpSYRwVnN5hcB8lbRjrJlpxDOUeDGw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-arm64.tar.gz";
-        hash = "sha512-3cZrZek3fn84Bbp4oOyb6FffuW34ZjSd8r+WMxKTPGY+XbmL2EQ3idz2RXyo+BVARFCUbvh1YhF9Mmw6RCNGbA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-arm64.tar.gz";
+        hash = "sha512-I0Ny1a+XPiOViyCe7MvuNfQgmvmLfsyT8WSIhp7vBymqODzuXGzCPdg2y96ICQ7F3wwxfTnT4X4JBRQDOS6pzQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-x64.tar.gz";
-        hash = "sha512-8za97FjVS/UNdKGzjvqC9ykNl2vS7Zi4RevLrELPDYzvUEaE/AiNSwX5hze5lr8zAuUr2cIwBd6ufGB4CyZS+w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-x64.tar.gz";
+        hash = "sha512-Y5oX2E5NUv7NYsfU5SjnvArjyYYN4lMMtBou5xlraeoYJx2HlYSRgHQncOJbT5E98pKlojb6GXz1080OxbpmXw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-musl-arm.tar.gz";
-        hash = "sha512-zu8WTMHk4onB6MPTaaAdr2xA5u9Uk2UztHpJ8ttCY1xPVXNi3DJEnb5HrT+PGESkhmG9q6k/i3AAIPjxJoj2Ow==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-arm.tar.gz";
+        hash = "sha512-z9wXFSsoe3FsV5YQFmEiSUBrg250N5uSFOi7eXo0nuh9HaPPLqxhXgcYmA5usH/Bi2rYg8/5VuSvmpQf987hhA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-musl-arm64.tar.gz";
-        hash = "sha512-ssdbRfX9nLMYemZ8zk+1Op72ITJG0T7cwGhj+o3fIwfh0txBQZPL3Q4I+p+hDJWwyf1/Gqtw3YVMOTGCRU7FiA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-arm64.tar.gz";
+        hash = "sha512-nSmpePwoLUSFFWVvjXr/pXanpDCB/XbxpZ6ERYQ+2aReJYuu7CqPVe0Rt7rTxt3J/uMKDpmla71R1VXRWwuwMQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-linux-musl-x64.tar.gz";
-        hash = "sha512-gaAZP5KjEgKemJtIY7KU70OJBYBTo4oP/37KHMlhtpzu3scY9qhmbzPS/ZFCmpgq/4T2gqcSZP6zgx4T2iMMdw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-linux-musl-x64.tar.gz";
+        hash = "sha512-5ERMgsTrShvmO7rkjjQPLYB631Jf9E4S7pyaVD7ac+PIKYkFbF4ABS2hHsNzzeIDVdwcSi81hhWT6+kDTWmtlQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-arm64.tar.gz";
-        hash = "sha512-GWPSqzeY79wrMwNO9X1CUoSaBmojE85ipXTlVtGeXpga/hPJVF621ZQ3hJcj4cg1DxD4BovPpreigVoHJju4sw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-osx-arm64.tar.gz";
+        hash = "sha512-mCiI6CireBX7FNH6vhvYIwZy3UJJkj5pujW+fFJy38QafXmBx7sSYLbjhY1IYUzyu2XJtL1dA9s8hfsg6JMKNA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.31/dotnet-runtime-8.0.31-osx-x64.tar.gz";
-        hash = "sha512-10x0M+4x3SpdZnLvr+6yotQ/qEsZsdQeQSrK3+BKTNQEbN3VHA4QJ98KI/pgZYh+ASOlxlQN4ecxdI0hynW9tg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/8.0.32/dotnet-runtime-8.0.32-osx-x64.tar.gz";
+        hash = "sha512-9sT7SAweP4f2AuIZ8j9eE4NOW2ovanKnWm6LGyI52lSsxXqOhaFcpPif0EKsdg899YVRcpA51PtfynbjqaTNTA==";
       };
     };
   };
 
   sdk_8_0_4xx = buildNetSdk {
-    version = "8.0.425";
+    version = "8.0.426";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-arm.tar.gz";
-        hash = "sha512-n6hSQPVIfSqv4YvPRUzOySRTSkVMRhNtyvzYENPkygCeI0rokmYXxP/uSOmL84jvJbvuRXBqxc6JfPEefRTZFA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-arm.tar.gz";
+        hash = "sha512-0kjt0UM1K0EmA5zm11oI9BMWsPhv45epEOO/qvs/B7Fg4mYYCwbDudkwSMP4vItjp8pkSmOP99RykrWat1TbxQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-arm64.tar.gz";
-        hash = "sha512-hKTQF9dNeqhC6YFnnRsETmvh81ubKyFAIeMLxAhx0BbSlhHMo3PYUCrVyJDjrTYO5pj5zy16TVqfuhAtiLoxDw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-arm64.tar.gz";
+        hash = "sha512-iklpRQG7Z/Nb4NNF/sTsZgt+MR5tMc3kjiaZzJTL2QHXHcWu9hpCvDWIPgF1iDzCWZ9/b/SvNSU4G317g0K+9Q==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-x64.tar.gz";
-        hash = "sha512-k0uAYKcZDlkJrR/QeF21QvSHs7v2zdFIJrAglf3Q0DlCmLFjQIXv8wKSj8zDP3waclPpuH31Vfw2/OgZvNLnmA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-x64.tar.gz";
+        hash = "sha512-gUHQG9xT9gSu07tmG2BHB6ZCCfipR82Bv5W09RiVFZPXeGQGkZH1TqXoQ2KkCdprD2kHS/iTsoPX4M+T4r8gqA==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-musl-arm.tar.gz";
-        hash = "sha512-kfff6HhYhwlRTWwWjAJYQUtAmwx2JTDcn1lGLiovDNAr7ksUyUNLyvKMCcHJX80WOneCuPgtKfucCrwY/fFnPQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-arm.tar.gz";
+        hash = "sha512-4greq3ltTyVxYh1fqLOru3l05ZhOC7m3vVFYeuzcGVaZKWys7G8/XXQpta4kMDEOiUKPji63Np0cnk1xlEevyg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-musl-arm64.tar.gz";
-        hash = "sha512-wbwT/hLuOyRbEGodjH9jmF31BN3OnRhPK2csPq8lNyak+C+dP+T2DmsKH2VQxcqXXUeBCWn/rqM418luZZtPyg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-arm64.tar.gz";
+        hash = "sha512-SMznvfKHHWme1v8Hhfn5Fq95aZTRI+o9LAztkHnm79c7KHYO1u/+X2MJTSadECb+jv+wXMPprbPKkp4FR/QWWg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-linux-musl-x64.tar.gz";
-        hash = "sha512-bkaa20HcWzdk782foMETVGhabYBIb7Ht1ClbdxGGqoEOvE937TQN5Ugrd9HWo5lS1tmKXMcynL1rPR11ZlOvDw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-linux-musl-x64.tar.gz";
+        hash = "sha512-0M9eIyVSF1BSfjTCSmtPwIYDb3ZsR7pPVfRHgoeaQHt0gUMgG2BrcHegmKMXWkPIkZP5SO5YsGGijqqkur/pVg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-osx-arm64.tar.gz";
-        hash = "sha512-1CFWvnC0iSNkeaQVU2ATqJqf1urKV9VxanAXYS/MZb20WQaJc9fP/W/nEPJ5mvi+6VsgRroDJ2LUffF29cSn1g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-osx-arm64.tar.gz";
+        hash = "sha512-F81AjJLrbO7cBtQfpybHg7m+Agxq5fNiStOgssJqeKp9CfODOAAxY6crsU1DdzHev1M8BFGlxqBd47HjejqlCg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.425/dotnet-sdk-8.0.425-osx-x64.tar.gz";
-        hash = "sha512-OydVI1iQXxveYA3QMVojBR7xy9BVpQ62TGde4loE5ljC7XNRdxJUNsW+w4382Vj+4zgplhE0gpnNNKm+qLgBHw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.426/dotnet-sdk-8.0.426-osx-x64.tar.gz";
+        hash = "sha512-RPU1bNjJapN1QFR99rcZlWNq/jWCe8OAR4VDzHt7PKCJZ5877gSY2z9jmb2e5rWCnztFK8/IXTyJlxRxLqPF4w==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -743,39 +743,39 @@ rec {
   };
 
   sdk_8_0_1xx = buildNetSdk {
-    version = "8.0.131";
+    version = "8.0.132";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-arm.tar.gz";
-        hash = "sha512-jjRjQdOJSyB7zA9T5CS3TTdlbnWY4gDpRE+DBeoW/kfWLYBIRECs7i20h/Nc6HbNQ8UPUBBzmr9JqSsp0BaJLQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-arm.tar.gz";
+        hash = "sha512-ad8pwv7sXEN7jyr/SAaVZ0hpc1QYv6avShSf1tnhp4TXAJC7m9/odvwHzwULmEU51tHFi04uwmpEyrceTWLiXw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-arm64.tar.gz";
-        hash = "sha512-ROJjWPck6gsnuo1LflD7StssPTmNZherp46m4sD6p50cphk6lX1M2NInj9H4Me2ePfSuFozYf4bpP7ul1nvimg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-arm64.tar.gz";
+        hash = "sha512-L9Y6ruHY0lc90zCT87JQugZBcjf19uq1vtld41WTgF2yD/upCXC766qutc4wpv+vT1ZA8JEYZe4lYigwxX4idA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-x64.tar.gz";
-        hash = "sha512-phgtPxNsUkSF2iSBVrJjAS66cBeaCEkTG1MxVIdw/BSaQjR/eGX9vU+BBXso+mjCOVqw6VSfLIomgxD0iiME6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-x64.tar.gz";
+        hash = "sha512-B8AH/ojASi6DMKl8Mt5aG7v6txndb64p0iXhpfDLs/oKnAuZh6S3HGmGhs+p520BsPTYSmfggpDYYAOX9s7z2Q==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-musl-arm.tar.gz";
-        hash = "sha512-Gtf0TWrMSx4UX+gXxdcSj0V4QpbySZjfKr0LoBFxkUy2pBbTqknxN1g/ICy9gHeF/pRXNOqJm4GyG+4Kha3oRg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-arm.tar.gz";
+        hash = "sha512-mz4MsmcVXYH5UNeLttYNfH0XmZfZQdgHYkhrXRmDlVNBUXBTtlnWTNy54GCGDuiAblwYdl9qP6yGma+D7iE13Q==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-musl-arm64.tar.gz";
-        hash = "sha512-qqPkhRZqV3mkHMfsM6A+Mi1Xqu3g3Er+2FDVY3Hp/fBv1Fju9BJmC4KkdzqLYlshOg23ICYjIG1yxqaKT7kAMg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-arm64.tar.gz";
+        hash = "sha512-CvV4zb8yWMNr7jW4q/T2LUU4Dhmddr9cl5EO3ZL9Bz84Ov1C35EV9opFY+HiagsK4jmNrhwcx6FfvZJ+JC4TDg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-linux-musl-x64.tar.gz";
-        hash = "sha512-73TGyCZNHH2chTSlVkd2cLeUAJZ6I8MJ4r4DY2gD23xvjCObXEWWzbpvCR/6w/7ZZonYvPWesKOslie9XpnCZg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-linux-musl-x64.tar.gz";
+        hash = "sha512-0gHSPQaMXDIMMSDAd0OLVwCuEQLghyCc7oyvNwg2cJ6r06gNEYS90TSwQXXfOq0SM8eVbme8xF/GRPx6z5Xbdw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-arm64.tar.gz";
-        hash = "sha512-SUYa1MhX6L3qIDW80kIsrVtxWZofA7zc+e303lQ0gugooY9fDPC8Kehq6JtfI2GPpV5QtLMyff4IdirXNfuc8g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-osx-arm64.tar.gz";
+        hash = "sha512-ab55ujK3Gl57Uf3jBSAX38uK2fOhXaUWII0fpVMM5WOK2ieqHHJEL5f3D4fkhxNuCZOyKTK3wA7j9xA9OMAs3Q==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.131/dotnet-sdk-8.0.131-osx-x64.tar.gz";
-        hash = "sha512-hwzCOeAu+ZZ0WIRToRnLPtsSlUVOTo4ftUuMMJpHkpcD7W0u/YNL1508ePtwKidQcWIObDhp0N72xtKtpfm4dg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/8.0.132/dotnet-sdk-8.0.132-osx-x64.tar.gz";
+        hash = "sha512-szziOF8yUvE89N0XepJGYxocCYR1h709xUo227W5RQigmhZ4BDKJUnw7AhK/Rs4le8mGhYiRzEuO3pxFEvQ+DQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
