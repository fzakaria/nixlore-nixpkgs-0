From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] dotnetCorePackages.sdk_10_0: 10.0.402 -> 10.0.403
Date: Wed, 28 Oct 2026 16:14:12 +0000
Message-ID: <580113.patch.477020218bae@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/477020218baed435ecea571351e4663b6003f444
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cad176e5180726bc2631df8ab36e228276632806)
---
 .../dotnet/10.0/4xx/release-info.json         |   2 +-
 .../compilers/dotnet/10.0/4xx/release.json    |  14 +-
 .../compilers/dotnet/10.0/release-info.json   |   2 +-
 .../compilers/dotnet/10.0/release.json        |  14 +-
 .../compilers/dotnet/10.0/releases.nix        | 458 +++++++++---------
 5 files changed, 245 insertions(+), 245 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
index 008899bfc288..0bcd415c4121 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-tNGgHdFC/Ipyaw6ex0iFcdurEGJLSYvqgYM3nM0Aiyk=",
+  "tarballHash": "sha256-I3UPn9Btwe8neyYa+IEBqMEhWVliBvBORr9fOIOqjKI=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.401-servicing.26423.113.centos.10-x64.tar.gz",
   "artifactsHash": "sha256-44rH2sWd9SZEUg/06qJ+lH0ojl1PajZbbZ88eV0i0NM="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release.json b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
index 98fb85bc6db1..e34070c3b903 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.13",
+  "release": "10.0.14",
   "channel": "10.0",
-  "tag": "v10.0.402",
-  "sdkVersion": "10.0.402",
-  "runtimeVersion": "10.0.13",
-  "aspNetCoreVersion": "10.0.13",
+  "tag": "v10.0.403",
+  "sdkVersion": "10.0.403",
+  "runtimeVersion": "10.0.14",
+  "aspNetCoreVersion": "10.0.14",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "a8dd0577c5c13f43a2f57fe33b4ff11b90f6371e",
-  "officialBuildId": "20261005.11"
+  "sourceVersion": "5a2162bea6845eabc1fc721624a43568c65db3b1",
+  "officialBuildId": "20261023.12"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/release-info.json b/pkgs/development/compilers/dotnet/10.0/release-info.json
index 9f2d0027a22a..71059352e26c 100644
--- a/pkgs/development/compilers/dotnet/10.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-XDpdzHdslNMUhTzPJNOitWJ/IknH3vuKjwy63o7NRjE=",
+  "tarballHash": "sha256-NZ7ju/3SVySItnXlWyC4LY9+7JOuhMMeI4UoJAatx/o=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.112-servicing.26422.108.centos.10-x64.tar.gz",
   "artifactsHash": "sha256-95RuI9nqT541WYu1ONHs4VmWiC9pkQCbc62pNVHte38="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/release.json b/pkgs/development/compilers/dotnet/10.0/release.json
index 396210245ee8..604c068b0ee3 100644
--- a/pkgs/development/compilers/dotnet/10.0/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.13",
+  "release": "10.0.14",
   "channel": "10.0",
-  "tag": "v10.0.113",
-  "sdkVersion": "10.0.113",
-  "runtimeVersion": "10.0.13",
-  "aspNetCoreVersion": "10.0.13",
+  "tag": "v10.0.114",
+  "sdkVersion": "10.0.114",
+  "runtimeVersion": "10.0.14",
+  "aspNetCoreVersion": "10.0.14",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "4099f83977f4d29604a9aeb971fb0a7bc1d5f699",
-  "officialBuildId": "20261004.4"
+  "sourceVersion": "0427b9abbead3fa64c6655eb4290c537397131fa",
+  "officialBuildId": "20261022.26"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
index 6e25f6eeb09a..9b161a142e6e 100644
--- a/pkgs/development/compilers/dotnet/10.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/10.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "10.0.13";
-      hash = "sha512-GIIEHQIsQohxLcoFf/OJglifzh33VDyJXRR8V5q1HupJhmV6GkIvWbZgoV97nZGw07UYaDjgsDLqYQ2lFkyM5A==";
+      version = "10.0.14";
+      hash = "sha512-eUqw1tTYl50akv8nNFnUZvyHXsjlx6xd3uMN4V1pNou9b1vFq2+XcWUGvOlU2/sgzuKHtrEFiEQzxyFEpTmEnQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "10.0.13";
-      hash = "sha512-/ds8Tnf03b23EVRv37C6iOXVleTn8zpNVYeNayDEfUQ2WAyoaulbbDYT24nCwSPXXqu9dGXR06gbISt329JOjA==";
+      version = "10.0.14";
+      hash = "sha512-PzuvrER0jsiaaQejCMxdu9e+ROpi9aTrGQMLr0JQpNizYm55QzXNvBo+9r3+O5JNn5CyP847pWS9ScU5eig6qQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "10.0.13";
-      hash = "sha512-82kRjGFuI7oE0u1WWeAhku2t7mRcBQSVPFU1jVTlC0S+wBtfKVcnP5ylUnELTLDYqZcdjYu9IwVXfkvL6cZAVw==";
+      version = "10.0.14";
+      hash = "sha512-tz3PuWZRJOQFeLhceC5wyMP6UO2YVDh5nPhD0F03b//m1n37fa6dSpDz5f7g5fNGNHyQ0RBZ8j+3UfV2WurkEg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "10.0.13";
-      hash = "sha512-VE8mNXuWljFOtfjF58uHz+56F2sC7ahlco8H9/Xu6We0+kRsQkVBJi7H9RlmMxx4cASyJfydSeNku7Q97MaV0A==";
+      version = "10.0.14";
+      hash = "sha512-8xmkl8ngucEaOgvjRDIr3I4K2Xxx5K9ydiAWSs6fw5AX6MWkTBSF7cqYOrRWaLa0Bpj5EfJrPTSUqSLGgJANBA==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "10.0.13";
-      hash = "sha512-N0hYFEX3bcXO27yi2yJueXNm1ziCqjMSEAbbZwIvPR82tQjPVM8n2IpLED1Jq7ut8ZJlBvTUbn1JK+KYhILlQw==";
+      version = "10.0.14";
+      hash = "sha512-obn/HAYT8K4e5aBYP25r2hlbFTdS58QMsUcwFEnxDIwmRJSeFao0aFGdmVbtrU1QIzSshSBXmqB+4625w7c28A==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "10.0.13";
-      hash = "sha512-0X3X3VG/W+UmO9EiS88KlEQ8wppRe0bctvc5b6qu8tFBxRFfg/NBwriNeR7LMYa0AzNachpvtmkXHE6WyI5zJg==";
+      version = "10.0.14";
+      hash = "sha512-YgO/Gkx7Ebb/0FIjQoNRdqn2e1IuzCZaiT3KzPkIIbTvQ17QRGfYNGBCDwkcMOtx2JOzWn0Kwqnuh6SdbSfZqw==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "10.0.13";
-        hash = "sha512-W1OSZ3iDAzWFspWzuJ6k4WUPndab4R6p2jj69NcI5G751Co081XM+K6BSAISQx2Gz9BlIP9f2AwgQmc/qWUVsw==";
+        version = "10.0.14";
+        hash = "sha512-9rMkXLzPCsNU/9iJlG1YPcPfxbHSjj43BH6cjal3GC33+heraN2VXOTR7NVnV3DhQWuKI0/ODER7HdgxGi5J7g==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-+oFHDejFRowp86/LQ1YMNf3uRWc2v5IkRAe2za/khdJ4zAbc9LuvVAv+XRu++/Nziyvj4tFOB8KRPtMKXBl8IA==";
+        version = "10.0.14";
+        hash = "sha512-u6q0tjYatAugSxoDrAG6vYVcuC7Nd96s5WXLHCo7AGBk4T43kQAZFa3YIpDc/oGbO4VEvzRvaaQOkxtBOpFNQQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-EN4+Spucp/yPiEVTygA3FTTy9noYDxnUDDb9mQ6PB0BkSn5IN0lhINOPuqh5Zxj29NJU/59E1HEqLzbO4TFEvg==";
+        version = "10.0.14";
+        hash = "sha512-UcpmRCl2A+RfQuHHs6CxaErtOJE53heqABJSIRezy6Pa4wrCi5heEi95DMYepn3r8QL8zz5CptiwR4CA43PrRw==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-xCcpVW3jRLfLScyeXIDiJSqpFI2r5+a8SEcjfaH8Htig1CH80Uk+h+0edGvPLaGEgwjJ/70mAuIhD+WXteH79Q==";
+        version = "10.0.14";
+        hash = "sha512-EtXOHonxkJL6n0wkN2eQqrI7O4P19VF8HHGfT86XMZaEUgXYg6UftnJ/iXa3re3tE7sSOIF4x/Kg6hoaA4E02A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-z5EQqXnArBulOqhgGZ5OlTknvQbLyuXCXNFYDKI9nswtixz24WvG5KqOxkw59pwTYiZ4Q/7aYQnvFq2SDQMcaw==";
+        version = "10.0.14";
+        hash = "sha512-m/ieK6s5RbG2CPljI+m6HdDkFg72H/ZSlanRER4btNulnlUvhF+/KJuVZOLM/K5IySJ+RiG6aR8In0uiOoWqig==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "10.0.13";
-        hash = "sha512-tpd4KGVdtjbQ3yUOcLhwqr3gNeHHnduvAM2giAymhIOpxFIiswHrmvzTQkh197MZk9ktvU55aSBkmJR6Y/lV2g==";
+        version = "10.0.14";
+        hash = "sha512-NAvr/nvfKQaXAk8oLm5c/dbiLdh2jeDrSIRzM2+0ayCdCZ9Xs0Pd6eMT0m2Ma5gHvFQ4KrUVYrOu/Y/2SP2ugA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "10.0.13";
-        hash = "sha512-i+xeWZgxE1UWyP0PQ/QQUtsQ3VEt+DsjPZpo0Nsr6bUOxMX7MQBct8VtBGJ9HQG98yY/u94pdAPyDY158NFXEg==";
+        version = "10.0.14";
+        hash = "sha512-8/ErdL8DoAYPpVAOZyVuiqgvYK/kDngUUNO6vnX7/GLCHPkdCL5dUSrc8MFRY9SV/0LnmG6J8Gfh9v8hNWQmwQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-25VU1INSGwOSmRgNfDWE5br/tHEGYxIG0syS4KNfgC9gOAtW+xk3ommYq8MIbZAiH1UaSCjJ4BDcnQzn4vTlAw==";
+        version = "10.0.14";
+        hash = "sha512-LGYEDpexlvEWfKYf/lntCOQmXWClhkeQW/5wqddzMw4UE5C/iD4G0uMmid7uXxXs/xbZCn3gtkaYgCdKw85qdw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "10.0.13";
-        hash = "sha512-GYbzBm4y5lgN1+S3SvVGj2374X+XmR7Q8NKBRY6y8TZDGj2TOoSiURg8Ijk5QT56ohIfSbOTCBfFIEVEZtLt9A==";
+        version = "10.0.14";
+        hash = "sha512-rBvOXLI6pWDugbrcgVL1mmgm8slikPdoTB4OMZBO24AcabRXvm5U2urwWr3ucKZ3JzWQeMw0Fq0ZSh6E5velEw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-JYesh+8IyrkVb24+GrWT/bQjmdPuox7WUd5HejKjeGEaYiV5CkhWUMVh9piZ2HHAnG8MhTQ+SK0t3Lq+S0bZkA==";
+        version = "10.0.14";
+        hash = "sha512-s1yCp4BSwdi/LIYsO861cmmoxH3Ww35Qh8HPAQs3BRa+i3j/XF+ZMVvoon95Xr6HK3nD1V8ssea9NGzS0LNvXw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-TIxscT7D3tTYA3oRAkjkLuOT6Peup8n6fRvi56RGkDVLVaOK6aREeNnMYva9uD/PxQsyTDvnmpIHZmM7yFr4gQ==";
+        version = "10.0.14";
+        hash = "sha512-DE88Kvw59+B6XKWhQLwhHOolbYEkNB/HjTtkTcspk834de60iBWnz2D6Zwvck93GHUxTFrGx8PSbL1m/VYl+eA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-yJ3xUvojbSbYV4H8r3e3COtAbOoawASogXeR3WLUJGc8GSEAeJagtuKrZy6aE9VqCupXU8Hqrb8hnK7gVzniZw==";
+        version = "10.0.14";
+        hash = "sha512-U3hoAD9ZqqCaWTwWRu8lr7ckqDF5qXQhkzGW0AFEGjWwJ2qO3l1IMrL26Vso43WM8fhYk+bsIj0Gmjju7gXeGQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-uTisbEjLVlrf4gAkvlA/mkJe7ISbhfasVMhMayPzOiw4Qv3doTPfPyn2JzfN0ZS7oKES1p8d7hVNmBzRtwu4gg==";
+        version = "10.0.14";
+        hash = "sha512-soeEvzKNynSs76bFNBtgWWPg3/2ZW3t7TUyAUEYk5+PNlsj3/hJyJHGHoCGryV4Bs0wFYSsFVj5+TZa2C+jTcg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-RetqimPTPg/yCy+h+qswPCjOB9xl65i5HBgpsrM8HdvKoK9LAB2ZCnk8fVlwCmMKC5fyjo/ZpD4D1H2nGg3JSA==";
+        version = "10.0.14";
+        hash = "sha512-z7/XiOwSqWTIzDZqO00IP3extOs7il1qwFNa6P87rVpnCp6e4Lxgg+nH2DrFVcdrNc2ai+9++i2303xn3P4lAA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "10.0.13";
-        hash = "sha512-FsGjvbseTDE2wxzyh/gNsjVLGkcoXkRobR/1j6NBX3bjDsaqey2NhKX/6pKImNkkiGtsb+GHMInGN004IkCPTw==";
+        version = "10.0.14";
+        hash = "sha512-Fr7IdXYFqRCfi0DUs/oo/Q3YgCI9UX8/l/NHoWW0B+rKABfvuozBtkpCTvjabF9RoAb7Vd9vCxBag7dT8KAhDg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-GKWEPtmhLGMQh9l0WlN2jfS8vils0LJhtASH5apyZtcz/1l4nUNF76H2KWDAYzp/9jOmXO/Z0eON9SBqE8friQ==";
+        version = "10.0.14";
+        hash = "sha512-28U/aWOlu44dhBelU8NZEr6ha+D3t2aI6gt/PzQSuHXzCMsla/iRJ97skD/YmBsly7+fg7CHDBkcYPlmRWAX3w==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "10.0.13";
-        hash = "sha512-+InAAsOlLBfH1XQFqvMl+KQ6mEI030werqsddjMxqftciNJucvN+nLh1aQ+5dIxKSN6MLDZ35qTKUwwS6VkeYg==";
+        version = "10.0.14";
+        hash = "sha512-OobOegSVcgAm0CHzDql/CdB6otcE35qsvoC/LmBrUzHmizLrV1c8SsvHa338fqipTEX0GE88Tsr1l61BBjlR8A==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-G5WG/JsgTaqozdSHLFij1Dwi4/OO87itbflthk57/Xxt4xvrnGwm11l3Y1jJJthdT0/pMWNPcdXxCCyw6Ly0Ig==";
+        version = "10.0.14";
+        hash = "sha512-ZiiQBsOdluailDf6kiMGIqF8fN4nllbQf/B39Mrkc+n2CMb2ZLc3g43GDo4T77aDV6gcmLYCNf2Idxc0AQdZmw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "10.0.13";
-        hash = "sha512-Uf4w1PLEnY3s+vnPlQbXSsVeLat1+YMkbhXCujtRpCcVJN5CdSvFeRWvXJ3KRzy3vALWFER6Jpfi0rvFUb7Pcw==";
+        version = "10.0.14";
+        hash = "sha512-SkOkZsJm0lWQqM1U34kM/zyEBrlhn3TGBHpNZFWOTrebkQL5UMdkjxwfK9Opuo+mvBq3h8Jr1lTLUOKyriGE6Q==";
       })
     ];
   };
@@ -165,416 +165,416 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "10.0.13";
-        hash = "sha512-IXeXEUH2P5wcIXVKDWp1UiKaXKVLFSGINIrx8JXSvM5A5wq+hcskzzjc/2Jb66MNSqqwkmlXuYT9GJ4yizDgWg==";
+        version = "10.0.14";
+        hash = "sha512-ShpJECGjtRvgCV3bBuSEWX1BD7YK0sWpWOIotb9yt+akylct4+eG6rsQNBjhjYpxli9kYJmK+m9vHjrBtLn4XQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "10.0.13";
-        hash = "sha512-eHZriTZ4LguDLJYJ+6/ZjHKNEEQtDD66KjOGSTuFghMkC5GDs+glZfBN0ekTcRKFVcMYKGTyZgzg7/Ok0cIvpA==";
+        version = "10.0.14";
+        hash = "sha512-N72/TcpS1QY49SEe1u+fILXWldLyPy02ILFX5RJsqoEmqJfW2b1tT/x8eeNmaHbbLJ9EPlL4CNTqhMCSsNQAkg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "10.0.13";
-        hash = "sha512-gXjnZz62FwTvKjJLMOAEGKks7yQ1yv/oFYn5iQiPj5r8KcFH/vjgqyicni+V2dMQ14spzuqv6qAtBGBiM0JA9A==";
+        version = "10.0.14";
+        hash = "sha512-g+1Pgdaw7gzB6j1/JF6jrkoqDXrH9/oVSbggy9txIgJAjHbKgegzrFmdrI0m27r4zWLaRTroU56xhssFr6eRIg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-OsD1O1kHfKRZZHlGb+6xgiiR0ibruR1PnAnnlOWU3atDzW5PvhFKBVjpsyGxW7laqGXIzf7pM1+tldUArhhesg==";
+        version = "10.0.14";
+        hash = "sha512-65AaJ7Gsr0+UtsQ65yrU6NNlfkpGdgpJxKk+jXsranU2PQFnu3pqe4h1JgQAOxMwF8pkNtHhKV1OBcEQU1e3tw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "10.0.13";
-        hash = "sha512-HYI8e+pTqFO1vstW95B8u/NV9kjxH03kicf0Hnlh+/2JZDfCFEFm/4QMcK0SYpZiToTzsouhiAkOr+1l2FAwLg==";
+        version = "10.0.14";
+        hash = "sha512-I6iuyU9J5B62jvvsJVGRx8fq9PwGPkeK16mgmejYqT0bWqai7k2ax0RRkCV/5A2669ZotJvrpi2iIJBT+W+rgg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-eVv6CPHngsyet0EQLuXxXa/R4OLyZfEd2M5eNPMO3lHuqaCmAneyrmuQLxOgcOf7cLEHgBichXeePqx6C75/4A==";
+        version = "10.0.14";
+        hash = "sha512-OtOLEwDfeIWJNsF3EPUOEx6YWrN/bSjPvB1mYzXrvjBY1w4ioShlM2f+7Wzmk+pTWICqyr7B5Yz5h2NawMCI7g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-HN9rPD3FRQ7HVvHegMmdJp14+V8ce8I5kXbQvUTfLU+tXdaELKg7NlpQRSwbkVIllJ8AB2XEf2v4O4ytWl3wqQ==";
+        version = "10.0.14";
+        hash = "sha512-MU2CWnkhpol8sJXzZ9IqxVQLjHy9cqHQahlI91BH9mbCoV6uRpN6q0Mj5pJLN9qT+LyAhrMhpari229D8QG5hQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-8UR0QzIs/ZA/5SkXoHZiCWJEQvrLQlJlnUJt4gCQx+KDT7cANolKPyX9gsH4E/+9TFdKJs/tfH37soRCwNL9GA==";
+        version = "10.0.14";
+        hash = "sha512-XVcOnSgh4EnuySXtcnNRlAer7C6LtXvyT61deqzgHHt4fn0nnpgwiC2zaLkhb7vl1LT1cHeboGc/FGjB6FG5pg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-BRES7qJj0gDnx5zzIzDY4UEkSe7xg5J6JBTYTHUPSwyilRx04NRV/L2545VBpJCz5yr2A5If9tax/dLcgmOXgQ==";
+        version = "10.0.14";
+        hash = "sha512-Kqx8Uz6dy7YheWnItPBlHkuiVvr6QONFAhFrK7Pbyp6ixMWWcS58/ToRrlXEe9eo91ZmtX0qx8CV+vNp8Rc9Rg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-DPs5wInsrAtk3Efh+Ey/Q+jkyPJZ/iWOlgskU7wlYgFV8FLWkw71AcSNxoS9sldWLZF0iza5T5qnzS0OFXNUlw==";
+        version = "10.0.14";
+        hash = "sha512-kkt+jqbr8OFoAuwLZ5mUKEFnJC504Qwqhgtj259288kKraAPNArh5usAHHSyoUAX8vnetInPHe7ccHfG9ykLnQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-0/onL7C/TK+A0kkCqMHWU7Ek9Y5xTgzL+Iu3f796T7tGSU+nCNELuAqvgf96Bz+eqE5hWZExam9QHQ1pQhBkIA==";
+        version = "10.0.14";
+        hash = "sha512-Cp+0XHjY+V7Ac2boAkKymKHAAvmpitw231tj4LufSuSlKTeMTRBQvjkKXR1ahkY/x+eCJQu3TDIGNmOgElkU0A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-/1GyFapjXBxLallg154odqJBX+H/Y16zeM8S177ERwlBbExuKxhcpqgnFtvOM9y/Dv+j+q7VCcmygZghPtIf/g==";
+        version = "10.0.14";
+        hash = "sha512-LqyCvEWkMshyGeeZ1y1KraQ6czMsISLmMB5VKDT4addsZysxjlMC7WbCryVokdAO7juS8htBOZ3+KaDY5FQ6FA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-/REkglvNhkHTaYq+6/YVY2rjleCzgNhgJ2/7bEvpy+38SyktZh19QmNm0261frVAGv2OWM5CtxO9rK1R6JYx8g==";
+        version = "10.0.14";
+        hash = "sha512-IfDwQKE3gcK9u7iU7C/bOaqLNfoRf6zvXzGLHsJAbsC7Shwn5ztRCRWjD1mKRk5XUrPO9VWSC1+q8oimXRDlsg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-UtomKpAPXuzPVM6axmBtkimSnOw1XY2fMTp1dUutLZ7XRZKHYIGSyAQLhy9Z85HLwifoY+w1zmN1UPLAGm+slQ==";
+        version = "10.0.14";
+        hash = "sha512-WdN/aKRDOjgKZZ1ZF9HAOTZM46rJYElLXoI4IbEQiJfNdAqFZYiXZ3mdBcgOmLuf5AVTeUg3ILxgkyE3VBDf1Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-sz7bDdmunUmbyKvp6++QQeXRWWZLmNWlGtImV9hK1bDK1sISmNzUsy2yNvtgT6nc0PJ/lYQyhR+u8HhXP8NIIA==";
+        version = "10.0.14";
+        hash = "sha512-IIj3QW0MZPRI7NOKO44MpNCMcgLo9+z9/CqWVmtejV735Aap2/cheQ7yGZS28H93+yu4LEKWy1SBcLi5Y4+DHQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "10.0.13";
-        hash = "sha512-qJUudggla9pF7Lu2Slk7ehf/CtRkOo20xA6X3X0SCaeNihP7E54wR2Tt0Qk2d+sTGDtxIcUQM3kyOtwZxrnL1Q==";
+        version = "10.0.14";
+        hash = "sha512-v8ircDX238iomoF04BL6nWLuiqO7MGiCO6VFsBlV4VYSNYgapxmxiQldwJteA3jwC9apaomFvgy4rxeIt3YCVg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "10.0.13";
-        hash = "sha512-n0qtCo33JMR7lwmeLYsyBq8NBMidxrFsYKCT4oX1djpRMvNurWSFCCGenFOIKVG01U3aY9KGiqiOhxLs79Jyew==";
+        version = "10.0.14";
+        hash = "sha512-XilNjytmMPmZTan5nX9y8XvTyxN9/KGxPx2WlWLUa+h9lJ8g67b1H8Yj4C+K0LixjbgtlGO5xlHHf4uUK2Gfmw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "10.0.13";
-        hash = "sha512-uFbpX/WQHcEXBamc1KKrFK4TTAzLAgaTdURPK8cwZNnm3FNnw11nB0HeK6RMCFcgkOH7Plaz4HB5JjF7phoxnQ==";
+        version = "10.0.14";
+        hash = "sha512-CLHAGeF9Xf/lXB73HjLxX53hMz2xm3LWlF1U3Yw0F80KH/CP76hY3a6Pa0yHI10pkpQ6k/NuLJ7UM70N7939xA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-XS/HVpyRbqQuE9Y9YoXicqbFcgGB7tVh88VQLoA2Vhz1pT6K3DGZI7kAWCAu6pwATBYrzSQsSVK1HhHfJb3PxQ==";
+        version = "10.0.14";
+        hash = "sha512-ZgjTTrzm/+xVXTs+MdgANga60kC0JreFffaUx1MRLtpgxyCo/ucI+5slSQTIdsxEyeg7xnhefBklRg+oi/ridA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "10.0.13";
-        hash = "sha512-F8KZvGile3V9I3PP9IA7u9suOHakrjSJP8OmBoQWzftjXMUnq2wQIWk4RUZHBMP8G6KwGWR1UCtcQgfpY8BlLg==";
+        version = "10.0.14";
+        hash = "sha512-5bjGZtoBn20vmDNE7UKGw9Cx4c4GUiSd2tO6VXqzycrIN3mUIKAa471irqfy+1MYGJXO0869iEug+O25VTtdxw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.13";
-        hash = "sha512-yRcefbz+OSAbXQpystuPosO4SHINQyzgWfCoeSTab2l2mHGIBYkZRTwebbHgoun4gJTULR7SYDl9TMOfXCSvwg==";
+        version = "10.0.14";
+        hash = "sha512-qdJXw8GqXjSeY1JzOnND7NqS6EIJ3ENeIgxUJ6Pfd0+zNGigZQjrZOWAS1CJQosZYDX0qDg0/hCFQGyE+QEX3g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "10.0.13";
-        hash = "sha512-Si4MeoFcFPN1n6/AMkLWWoiSA0El8qzjb9gpML+VnogO7n1j+isTDhrW9nNHxOQt9KsXq2zq3tfgKHvNMcAAUg==";
+        version = "10.0.14";
+        hash = "sha512-XS4LNBTTYXNneWjJjgfWhEGnSYAYz3TiQg12UZQWCQV7ms+AZ9HbONX/O2UZqyHAOXRM5LpIaRQ9X/dtft1HSQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.13";
-        hash = "sha512-7OTjwkb7R72lqa8vClrjZurvygsL8HJwEv279KUKZXR8/RxdMLoRqSzYCDCQB3BUOP18/nk0lBYt10MaMsDDaQ==";
+        version = "10.0.14";
+        hash = "sha512-gd2h8ho8PYx5o4ZS2eoDbgL3qBWSR15EaUPbYPkX7I5L6imQpro60FNIs0YJLacqQE6G7amHYF1wWLWacyd+3w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-Ut08+QwH68EMIWSOZSKj8ZAH85PYoV2t6Nsl0JBmSto+zDQV1kSJvVUcAOWVhXRWUr3TajEYh1ciay3SsD6coQ==";
+        version = "10.0.14";
+        hash = "sha512-7UwGrgeIXSytvu5bGQHOCevIOX/9lMLCTTLcJNtHfXhirEp2FqX3tiBEZgsxmae4uNrYwVThjQj/J1FmNuxmYQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "10.0.13";
-        hash = "sha512-FoVvaC5+klxdSFQ+YqBSb30k0uWSrSOyuNgdQD3OiqbwUWD9472gZ1h9pG2VtgDVW/6pjcRb3lI2OP7h7X1WYA==";
+        version = "10.0.14";
+        hash = "sha512-Ykhofl1jAu4+hfUt2/89z6cbtpisnobwR+340N9TE5qXk7UtMl5fN/jxza/hezlRRlkPU3RCPsGRBMbpTXpwFA==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "10.0.13";
-        hash = "sha512-9F3im1W+wovAJ0sEQdv2z1sm2Jg8JScsatWsXjeNPDGtQHyg/U1U8AkiEJSnUC3GlexbqzU8fQdWXTq7dXDXHg==";
+        version = "10.0.14";
+        hash = "sha512-00rrk0lrVjPzOoBdZmaRwhA44K8+Fi+2DIcXsZNa+H6LvCM9tuQi0pdcVTFnmyUuILt245xo+U036NXtwt0chQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "10.0.13";
-        hash = "sha512-ikfCFLtOuYsrW0VHHn7tRflsVENRgljMQQDbU2gKawFmPpp/L/rZeiHQmTBWjkVWNAUBvQWUucWZpxxwPXVHZg==";
+        version = "10.0.14";
+        hash = "sha512-KyWzrh2Glb5W90Y7pwgm9hNctD2MHTUXxEuACHlhKWZoaf7T9rJL7/IRobRpz9vaybwWtGyfC8Hc2cIifTR9zg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "10.0.13";
-        hash = "sha512-sWc2WzjucvCryxDBUDjCph71On8TxzH0BT3q3wJ1yVrRK/AUHx4jW9WjYPO0kA1pnzbI3PhdWgXwI4JndT4dMg==";
+        version = "10.0.14";
+        hash = "sha512-u1lsqblXTPJdwtSauZdCv7U3pYdAsSXjvDybS2Rl/rGGOLqMP80ljy/J79W9Ck1OsQFwa7297qUjm1YIwFOTag==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-rPy7+J7NX6nAjZpIzacxFfDe5B5LXP6IM8dqrwlLAO5dQGMhXNVbKwru2oAbiJGWrX/dLyzbR5ZkMVaMWdyR3w==";
+        version = "10.0.14";
+        hash = "sha512-JrLaNFJh+iGDC9zaXhG3qwYULfKpApNl98VhlOEY2800Kxt05rlKKDCUoA6KUqFkCHMEiqvk52SGkKJgR/P6ew==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "10.0.13";
-        hash = "sha512-+fcUY71mPmn8arXzGh9MFb+cZkGRxnrfISqwS6uH0BSjRIzdGSuYzuWU6QKVgp9TGKpe4lx/SvsuqqgjRh9Bvw==";
+        version = "10.0.14";
+        hash = "sha512-D48gGGEx53DjsKJ3bhofq/4V+UomqsH+5EoE0tdhCuIbDgd2/zhH3wIoS/f7DqJ01t+RwrrQrVSGjLzl46L2Sg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-/EFfOaa0F1geXvwzCXiNvGaV6mqdNL7H2sJ6vLQ2mkMxplZKyRXdxRQ+L2CSw5JQPQF1Q+U8IEpM0kLTeTbL8A==";
+        version = "10.0.14";
+        hash = "sha512-SrQC9AOp1y3wumvs0zlnP/v3mBxiJtx80fmuIi5BjfLwMfTsM0QS1TwQNoekMjIczddtRnwIJgQkx6TpsQkoPQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-ZKcKUW4IxzzasxS+aitPrc4vkdyPZBhY7A3tZY/yyjU5DuY8YgGciwXUKtO03tIkSKEEYzgcaq5qz7uMcerhFQ==";
+        version = "10.0.14";
+        hash = "sha512-seOrLS1kMyoJvCa1fWEmjYCiVGB+Qv6C6j4YndDtHrIb49wMEfH7I2JnMV5bUuPMTRJz7F6GyEmFSAShy93Eag==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-t1bre8Gyn+Lp1OEm/5dEr3VZGscoFOlY3vWxVfs7OuqLQKKrCYue8Z/hxEPvSEO1u6aI/BObW92rbbC0ajKUqQ==";
+        version = "10.0.14";
+        hash = "sha512-aaaa/7gTMAMy7wlLle+AU0VZhYoMUBmImsZI9zcdrpSiZvb1GVVzsyQnwp4vEg+TvPRwm6qQuWisowO1q5AhKg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-dYJQxse+wV2V4MWcHG7zjf39EWS0GciHpD2JcXJyyEtxgfRmMcOBU+mp+XPIRcH2YyKx1D406fa9jQVzBz2dyg==";
+        version = "10.0.14";
+        hash = "sha512-gE41ik4tF2dSyYm63hJVseHNZdj0WNBzNFl7Zwv/AiyPxk2oE+pzqQIQovuRfzh7XPsJcUnLg2Vvyjt/lcQe5Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-w06ziBrKBpaS1G2Z3hM6GDYcBV1O/KRzH//ZS+IgjouMnlJUO2pl1PL3a95UblAywH3DrJHwLy8/yrR6Yu0LFw==";
+        version = "10.0.14";
+        hash = "sha512-SaeXGZoDmwJs/4kLtoaLvpFDl6lTOEytpx/ZR3jtqVRI44farCSXizx3K7QX5T4sBMgLptfLF1Z0lfdGO7qDpw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-Jo4hEcZA/rdEl6NVO5iQDIiujr5Lhai/2SSgOIIsx0CnyCz+rjY3D3S6YlGR1AVbk9x/yLhBXRiPlyXz9n0y2g==";
+        version = "10.0.14";
+        hash = "sha512-zrBKxeWyrIBuxESzTvusPYG49Pl7J2ajUmxqd6MNuhj07d2QYH/kp8bSjci/10dYQ30+tEOgoVYkuMkNqEEYMg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-8G0d6zX9i8oThEA8ieZ6RUcIacpCEgja2grvCi4Z0DkWd0rAJFBVlZl/j9mXuGzMXGOawVo0sD4jwvpdlcAOYQ==";
+        version = "10.0.14";
+        hash = "sha512-YDHtb/zQKor+wQJpL4QyH/iBdAgXz/mpb6QMHU7dh6d6uKWHSrvmrtWu7twDJJA9D+JtNjUS31OopD1UehBeWQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-FnYzH7x7GcAjBpNDzxabDPO8Vx3BvCSlcgusHolPhOKtHdoL787gCM8UHsEtE+ZW7/dPAAzLG2e4vQ2oJtyBRw==";
+        version = "10.0.14";
+        hash = "sha512-OQVIOSu5UGOlBhTsaYRyrtRiwbAEfplTx+Ln51OU332ZSocOskRFw4IaaDJ12Ke6ekFJGAd3i2yLFcjb3zmJbA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-vYodKjXjFrgqU6/nRj2GtAZV19+dPwPA9hkzHGqOgET/v+xAvUEJqbIFJfVjmldlVreyo80UDw0fVF/b4/X3vQ==";
+        version = "10.0.14";
+        hash = "sha512-pvXNq9Fh9CJsaBZo3RBPG1HtCcIvOxeoCzpQNg0kiuNpqZ1egbe5bPDzhTxODyei+/nsQH2UMvyTfyyH5KQE/g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-ez525abCViQgUsv5gP8aZWRmBTj+0s+rLdsbBBTf1gY3Q8+c5aSxZMi/UvXCkZkQHsAknzBhefLF4whjQQK4Qg==";
+        version = "10.0.14";
+        hash = "sha512-0Bb2ZMdtEr7DZGZ5uJtOmTFx83tvy/dM8UYGDVa0eRJ7BAmeTiZYZUfUJrmQSrSU+CymP5Do4T0Tpt0HUwLqwA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "10.0.13";
-        hash = "sha512-r4TXoY3hD8La7VrNzG0yiUUK8MlFjCnu1+gn5wrfQsbcf8kMfiUcir4rD52+wxGOFXukYGJuYpnLdA/TTDWnQg==";
+        version = "10.0.14";
+        hash = "sha512-mSR4ZA6Ntw2QBkqPFp4s+k79RRdg0Z/P0u2eGIbZtfmnbQLPWFqj7FGjE7XVdLOLeHRXRMsDDeI6XhZsTx64MQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "10.0.13";
-        hash = "sha512-DCbkCS2T/Xs/jvv1jZo5qPCtmliNWCRH/5rHfPQShHw2Yy9mydpcb3+a2zNK8Rm6X8mucYWBftlySHGVOQUzrg==";
+        version = "10.0.14";
+        hash = "sha512-sFXQ5snIEdwGEn8umr0TxoLXIa2ubuQZFSzRogkLW/XQmVOLb2hwdmDPl7wBQYc0rb4Qo2eUEVsjD5elJFQx9g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "10.0.13";
-        hash = "sha512-5KWhUMEaY212eyln62QhuCyeMK/uXYzi1a+IKf2sfeBnTRJ51r9+pduDYgL9LPj1VollpORWoZcvxSw4kuHxIw==";
+        version = "10.0.14";
+        hash = "sha512-VX6JXS+AXtCL8brqXN5qvXmOzrlHOraG5T8dpdn3O1IL2knDcR1XwDNWZc2lLWuyg3u1Muu4zme2C5VnLOBoMQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-uZITxm3gc6ygACd0u+BLq6jTZ4plucdemr8hZLpGtKg8gb8NP3xg0LOUwBvMK50QbzFvWZNeAl9K1AKHtr6V7Q==";
+        version = "10.0.14";
+        hash = "sha512-DyXikUG15BzvPGxe911+gE6zrn3Qs+NIWsNE2x1d/2N79ZJ3bCXkIumyLyb64cCNEoIoqwvQ1FdkZuxC7lit2g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "10.0.13";
-        hash = "sha512-GjdUsgToYNTMe8Wg5uDmsWDNvnsSVPkHlqBxL5ulOYI5ZrJzuq8QV6If60Qv4N+KbbSKRFdUyZ0CS+3fvOmpkA==";
+        version = "10.0.14";
+        hash = "sha512-ZmSPyo5Oz6UDNE3+moZ6VZBKNH/tZRNvCF+j8ssby4eKI0FlTDMH1rcdszdrk/nRhPidzmvg0XdPkZ02ZEG6Kg==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "10.0.13";
-        hash = "sha512-/CWAZtcRgPLHRsHm2p7tB/LGZxLd54fbX1H6XOJI4XF13TrkQ0eSXCW70yHE9pR6hsZcl6a+3XHo52RytkeerQ==";
+        version = "10.0.14";
+        hash = "sha512-1k8096BmENepiqExfgA3ndME94v7RqMqTqLrNMyN+FpqD7WD6jKL9tYrYWi4WKNCAgvRMFVlAidzA3s/FDmIQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "10.0.13";
-        hash = "sha512-pOsn0cBhrZpyplii9TTHuixb9w0PcnQZzJxa67z7/1BDdGck9ATUVXmO8UUrSnHI63+RepeMgR/Mx7jjV48o6A==";
+        version = "10.0.14";
+        hash = "sha512-Kn602fS/n6hsgpCW8HzykOu31D/oNrxhETNlgoou5yj7Zvvw9KWX3GnG7hevtm9R3VKdP1kPEfQ0Y3eo83YafQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "10.0.13";
-        hash = "sha512-55suoRAIf6dVjOdPhHxIElDa2GBoqVZI70bG4zq+f2pHQbGV6yDvztsXdit4pxc3Ea79X0Kfo78Kncjt9NauIQ==";
+        version = "10.0.14";
+        hash = "sha512-mLWGagTP5n7nMfJQI2XpXRYgvPcnyYvAc8ZiDfum8ShM0UcrPDyfW4Lqo45UtlCHCucERUHQuMTI6ybVweCN9A==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-bN46/mHfkhh8zP9R+PmFNU5v/LYEotfG8SRl7yBy3NnHB01ryupAaXSA5cS0aTj+QlGk3hJfiFYl0GFymAYQJQ==";
+        version = "10.0.14";
+        hash = "sha512-uLCz3X6KYE9BnYOOG/iHVO1q9usRUJD44J4c9H/EuXm3lNTT9ZCXDwjqF8aQCQVItq9/yO1Etc1TTi/GueI9cg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "10.0.13";
-        hash = "sha512-05cbPxBACiyAbBQ5l/OaUfmGDo0lKM4FnODbX1AkrFMs1ZXruYdYb5v8qQmiBypvXpDJQNfE6lA2UXb1ZJHXwA==";
+        version = "10.0.14";
+        hash = "sha512-932Q01OgC1k4vtlOWSqCT3+fHDken18kfcyV5sNSBMrKNGuXs9XBcK+GqFeUS65BgWRao4K8BhbaJYxJRythsA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "10.0.13";
-        hash = "sha512-q7lmoi2Q2CWH/+lsPfvKDkCqq4ImZ3ybOXLzPp/Sw9eCeYmCsywD4gEmvDXlD9KTYE8srwwT3qdA9g7L4TeHEw==";
+        version = "10.0.14";
+        hash = "sha512-IxnELWV90TtAsOxP+F+ybzjDljfVuAKF7yDXFnEhY1t0LIi45GRosgx4QBFILBt++IsVuK6BktkCH1Fpt28/3A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "10.0.13";
-        hash = "sha512-J0I5+RB54wnCVSnTTeyi2DnBS3jS/tnpvhgfA0wBNAI6OeOZpiYz+n04NEWiwL5gSNqMvvDBh96V+uJuCmGmhg==";
+        version = "10.0.14";
+        hash = "sha512-nH+5l3opHzzHtkdPU1GSyPRc3EDVYT2Iks/bR3X22aDZGbQg3vCjAbSBoV82fUVvris7k6vCjpYZQ5edp75OUg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "10.0.13";
-        hash = "sha512-lP1mxyuZRNer4T8F96D5jdjr9UhK3panlJL/0YK+ef8W5qLCfaJBJg3hdutOASlfjM835VVa+jh8+pRh2wyxdA==";
+        version = "10.0.14";
+        hash = "sha512-QSPp/M2T030+HPgeXxD7fwmX5lSPVKP5CEddOBBd8zHK2QYdwXsGh6OnzF7G1rQk3eNnWdS0VKmGZUjHm7C5gA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.13";
-        hash = "sha512-gILZxaHiA9fgxpeojkbhGWHbb+iK7f+FW9D6cvNJ/XbpPb7scKSgp5Zig2RKbhuYYY42D2/+F1tL1SeZ+cMiMA==";
+        version = "10.0.14";
+        hash = "sha512-ci8owC2bq9Bz+wgyXAnTILul9fjQskeq7sO4G4RJHGcdfByETQt1j3SRGB3dt8wRQF6fCDG5RvlUw90eGnNaLw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "10.0.13";
-        hash = "sha512-msc8G5hwoXmJ/h2NXtikbU11FQroY+hl7Mwc04wct6UciLBUKPJ59zn+Gjd/ciiVbTu+vl5dUurPDkwb8D5bCw==";
+        version = "10.0.14";
+        hash = "sha512-dBy7TZgXlK1x05MWLpchHvYayVSO/BiZcPGG3AsBITSkIHUVSPeqbFJPESWYUPhuPI5zjIi9YMYecppvFv9j+A==";
       })
     ];
   };
 
 in
 rec {
-  release_10_0 = "10.0.13";
+  release_10_0 = "10.0.14";
 
   aspnetcore_10_0 = buildAspNetCore {
-    version = "10.0.13";
+    version = "10.0.14";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-arm.tar.gz";
-        hash = "sha512-pb4smGwBytJChSloBHHmsDDxCzEMzWzzg9r9uLl33z/3siHv3seSqsQfCkmG7eDKMBCWLvKgPCxgYy7zvCkzzA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-arm.tar.gz";
+        hash = "sha512-wFkAcTEbMvPKZQ1TmvIgbjwklOPZGMFYEXZYCmbaVCLGXA6PfdxRAXvK4xJ7vvJeqFF+sWyzVDUsuinoJrN19A==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-arm64.tar.gz";
-        hash = "sha512-f3C/EvcdCUk3C11mga2XAtE/Xx5Hb57I8EVcVkqbaeT8pFXT0gGu+FAP738kRVsnh3IVIjPVo2odt96a+tTtNw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-arm64.tar.gz";
+        hash = "sha512-tdXvjq7joOvSSjWb6aCkz2e4C44uObVUJ3eOq61iv2OQq0gQDTsTTRUkNrqho7v/FKV2/qGi8vejlnBwVjYa+w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-x64.tar.gz";
-        hash = "sha512-eyDUFk8Jfhz2FtgXS2pkvhAObzDcTgKLFuVR6LDIbf8O9CS7S/UtH/DsyjjhAtP6gIFOBsuFoy1u7kw7mXZPeQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-x64.tar.gz";
+        hash = "sha512-3QJP0mFpJqVVt1y/eoNvbc6ZgZnwWW2ddWdtyiudWcjuhnPGrCNHPA8aS91Z61zQL+mrCX7q8t2Mi9EXyF5wMQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-arm.tar.gz";
-        hash = "sha512-Uern+DQd/mxRoVQQru9+Pe9hn6sfjOoC8x2CsaColdqALRYXGDXKzxR3rG5RaiRNzV5As32J+G2acVP3zK2/og==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-musl-arm.tar.gz";
+        hash = "sha512-Y37jxLGTuC/m3MtVP7zdSBolNgLrobAF+0lHQCDrGQaGXkJ2EOQJYtaJxv4Xb5g5s2RxUeaGaxTOP7M7h1Se6Q==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-arm64.tar.gz";
-        hash = "sha512-R7NonhxxteuY4ccpvaWDnvPuIRK5XJtsRCSglNd5Lxd+GLaAaEBcPJCmEFyfSBq8wHxnBA3Os0CxJc/4Zs3qEA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-musl-arm64.tar.gz";
+        hash = "sha512-weq9sFQJdPUgmpNGJ5jYSDe5ypbqcHJAS35XHSx0VNCUkCU0tVO9hT6BcseGwtf8HSLQ+KDtymW+2kQ99rMqqQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-x64.tar.gz";
-        hash = "sha512-+mDevIKE0BZ+X3voz65okZIcyrD6go8Cnd5H7qAf5QbZpFiBZSlqd45YzHiZT7EudbAOyghlsdDtjiO+gSST0g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-linux-musl-x64.tar.gz";
+        hash = "sha512-LPMIg8C6jKGpahWBpwcs7CKaGafcJVjInSqp2YmOLPiv6mu4489ZaHWFxm6tfauif+Yx4kHXKQ+7KUQl7XTFjg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-arm64.tar.gz";
-        hash = "sha512-sd2/bERBz0k4AWuDZgZfE5lVHUOgsS5+ay1FNVqVUPTzn2lEzduuPo1pigYhOx+FufjiJNnaqOr1GiBIoGLecg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-osx-arm64.tar.gz";
+        hash = "sha512-IyOxurKuci6rJXjI+Ds+JKA4vRPC6QAc38NDcgGub7JrOUkguCqPGSrQjRB5GkDjWifb/F47s9ZupwPJP9Pj/g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-x64.tar.gz";
-        hash = "sha512-JB5O4LGnLrAyD1B+lJO9Zv4TMc1XHfz6si2T2KIa5n9SPIgGoXeo3wW0xe4q7eN+JdodwBv/xYKxQ8CLQJ0KYw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.14/aspnetcore-runtime-10.0.14-osx-x64.tar.gz";
+        hash = "sha512-AWM3mm7i5jWQV7ItTmiUFky7QXXpgx0lIeS9rOd+pmrJ0VjiiHE2N8vPRVBxhrVQiJyXBwfMgj6c2PrZJQzhrA==";
       };
     };
   };
 
   runtime_10_0 = buildNetRuntime {
-    version = "10.0.13";
+    version = "10.0.14";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-arm.tar.gz";
-        hash = "sha512-sfLEAEwfPmutdEj3JCE9o1QoKzybH8V+LtSO90p0f8n7sjjWgZ5s8epKoXWiTU5Nn2GNYB/4r/xTGxyosY2/iA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-arm.tar.gz";
+        hash = "sha512-Ut2rKbr32iW6eaATzt2GHkleAnY1F8d50C9Tl8j+3hX7wJXwprsh62//CgkpNkWizjrjyx72rgprivGsW1PCTQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-arm64.tar.gz";
-        hash = "sha512-+fCwjn11/5UoMpJQv/5YQYqcHWokZ7x7wZZZt7OF1nxWbbhHfYDqTAh7St6yzAW1HjPsR62Xe5fx7tfNQzvoyA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-arm64.tar.gz";
+        hash = "sha512-meHW61096TWFNAT9N4x3y/gTvTrglIN7WliQAKSSwom/DQHYpr/5m0RwVy2fhdwLQSObW3gB4DEZe4PVJ83+sg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-x64.tar.gz";
-        hash = "sha512-lXTZU2QRBAlBZzXnhCeW+NYUwh10yyXSBKPkz9EbLAXv3xnKibgGllCgT2St0nBZZ9ywS4Zlo216PzCl2MBa/g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-x64.tar.gz";
+        hash = "sha512-Y0MmAoZF84cxyMTnGmg1bkyg1rZgcTmiNKt2Bof3QgY+2vM6HyDdphV0LS3IMAyi/4V2GdUfuzgJA4O3EzSviQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-arm.tar.gz";
-        hash = "sha512-2OArFCUiDyqAMHK6ByRYccSnfM/ANzsc2YNJKcGGdUBvlFaojXCs+rjr5TQ7uib64DyDZ8W722Q3GqBMT3Pr2A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-musl-arm.tar.gz";
+        hash = "sha512-1C6NGuhOZqqmEFhdTEVeeg8LTTkol7QtT8cY96I/JtahpgP4oCCvMZAlcypIXnx8XmQhbeeCmkVVy6o+VsgiVA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-arm64.tar.gz";
-        hash = "sha512-c2EiaMp1XrAlG+0XOuA2Fs8Df8h5ZyIEZXfWEwo/J+c53JN+2PZHn35t3WtwNszqfiycjixcG3m9J7FmFYgeRQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-musl-arm64.tar.gz";
+        hash = "sha512-CPGd053+cF4TM8PuY8N74CfgYndo9QSL5r53Z8I5rKD4Og7TSsBEXNL2O79e3ZSDpqwYTiY5IyhPKU4GsPZpKg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-x64.tar.gz";
-        hash = "sha512-N5Dcpn4z77GuKwsN0Uyyg0gvNu0gEnDf+gqB3O1baZba58LTzVcjqOj+Ke2hQLSWaLRPOUE/dfjU2rzEgXSYnw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-linux-musl-x64.tar.gz";
+        hash = "sha512-tuGFWz7OMx1tWx2vTtCiCZMbhSfs6F7/bYQ/8+a8zUvIsMSEytp4MqRTz5Ew6P6D35YfEp/PTmEZmtcBgUA58A==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-arm64.tar.gz";
-        hash = "sha512-M5xbAxtf19ZO3ScxSh0PihMguMYfmsMFwdTNthyUvEOEgoZ87qCdOPxxlNoqBeaoaxZJkqXseT6j1lzM4OprrA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-osx-arm64.tar.gz";
+        hash = "sha512-GcV4HcL4dgCGWIa4d0pMWFHK8fXPP1kRhbkisOUd6muMDtC/gK5NO+Lgg9tmISQlh0Pnefq2iFMi1kHv9SsDgg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-x64.tar.gz";
-        hash = "sha512-dzz1tjVlxKA0H7VFfzR8ZEAc3HPtE840+ILJlPyMKjEcVumfdkPx0EiQ9KyK4sRSTmBz/VQmDi0+JTjtfJUddA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.14/dotnet-runtime-10.0.14-osx-x64.tar.gz";
+        hash = "sha512-sT1FPmDz1xh0OtpXENAXRSTL8W3q10qmKvbMJYvF9zEOjsmR+pNl+Ev3i7GYQX3c6xOBrPVX7VKrAwCiG2cVlg==";
       };
     };
   };
 
   sdk_10_0_4xx = buildNetSdk {
-    version = "10.0.402";
+    version = "10.0.403";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-arm.tar.gz";
-        hash = "sha512-0kBA6B3Rgv4YHHGSEn2C4O/XgwtGSxBXeStsyfDOoeJo52bRv7yzqHok4l6fAUqp9opdE7xxi9FbidR4Z2pxxw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-arm.tar.gz";
+        hash = "sha512-pTsfx+DVCaQP047j35PsAK6VFGXQIZjMuafU6tYRseJifuI1Pfb9HyVZWlWWv9NvOM4kn3shfEMqaTpan5yHSQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-arm64.tar.gz";
-        hash = "sha512-24WuhVJyUfuxKQcgrDvzJLsdnup0UW7yke1Lsfj/bsY6F1kzZ/SbRWEV6LJOrW0MLs4oAeUB82ps1ERO0BpJjw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-arm64.tar.gz";
+        hash = "sha512-CWaqK3D0Z3uDGb6d9Eenig3NYWSDZCW1Wmj9cU9AI/64e0ysIbmplreUcq1USHzQrc0qnf1XDisqHSZCOiuqmw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-x64.tar.gz";
-        hash = "sha512-GQSpjdots0uni6PE+xsiRFUymvkcNB2DVHhDwYOeESsErmme6S+iRJqPYiSRlqk4cjB4wMYLn2XIhTnVaHcpwg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-x64.tar.gz";
+        hash = "sha512-t7PYRhz5iwfSVSzpGZcC+jrQEKwmcaX4zVE291NOUPaFW6e7sCsRSUVj8dBBVidqMc2hEDuQDl7s0NlHPce5xQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-arm.tar.gz";
-        hash = "sha512-YdgyMOdK5hPLUxgMQqR/U7kbKg4zP4o+XPsPxrMxjVJ3ISEeBY8MG3zqDGrv/u+6LL9tuyl/de6DTN2nc7CVyw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-musl-arm.tar.gz";
+        hash = "sha512-UhqIXlndxchPpXMZJceQ31MJb7Oml9B++7t3rjLECTw9HD/byb94V0mCLp8oVeQMJKDb1WxHDezIGYknLs+skQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-arm64.tar.gz";
-        hash = "sha512-dpBDimT+mbSClLrykZhkMXIE6ZHcPspHiMISnUdAaGkTLuKIgcWIBxYjEJbFpWdDsiqWpXERWp8dEhkKBayjmw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-musl-arm64.tar.gz";
+        hash = "sha512-paiBQp6Hnw/wHoSnaNvAIuf+0PTC/kk2wL7BNPoYTRa0L5jh5DvBwP6l6c5EL+V+/Ie9wEAj4zf5sAE8hJvCsQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-x64.tar.gz";
-        hash = "sha512-QXoQu+2jFSKobteKMGXIc+yP0Z7limLxfSWE1hLboh74MGqoMwuqPke9lVNgXpQ7Sox7jeaVfnUlF7yOQ/+RVA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-linux-musl-x64.tar.gz";
+        hash = "sha512-fIWAausVtcAuKCI0UyrFmfaUCeRbpO8JwT6EhEHToJLE4DDvquy9JxiWxBN0KckNrz9EypgF+idGjMIyPGcKyA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-osx-arm64.tar.gz";
-        hash = "sha512-7g03nBROvd727+hR4VFIg9G2lUMNE7P7E+gVP4R24eWserxCwIZoRxqvTXOP82fPUwCYRflNIkuhJv6+dNALdQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-osx-arm64.tar.gz";
+        hash = "sha512-WJPGa0jqNnTH2hhQEFnWBulvNnL6vk1eQXYuaSx8g98+4LK53FoHhhkdotxBPXM1FYEBwUyTWrIX8xrCUpdw8w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-osx-x64.tar.gz";
-        hash = "sha512-FijgoHJh9b1U3eNwxTuQy3LwyIZn183jS9Ypl6Kf+PMjEPgeCMhZYqKwIhwFNo3zf7BJCbbxQxspP0Rez4lSkg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.403/dotnet-sdk-10.0.403-osx-x64.tar.gz";
+        hash = "sha512-zpXSJbhtJAHxEcKqbfD15oVcN1t7NKtKc9+QxW8rD8KkQ5jP5FXLaJZwvIWQAS6UO2THpZASKvmM3AZ3IbEiIw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -583,39 +583,39 @@ rec {
   };
 
   sdk_10_0_1xx = buildNetSdk {
-    version = "10.0.113";
+    version = "10.0.114";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-arm.tar.gz";
-        hash = "sha512-otvPztV7ZVPz1A/lJsFagWXgzg4hXSxONWHgrcSeYKJcTo2XCrSyXTENG3q994GXmqTQDf2uhGT7NgE5Ax6Q/A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-arm.tar.gz";
+        hash = "sha512-8PfnoZdg9yIfoXEWkTKbMLte0IQbAnSOgvF7s89aUAm1UJeUZmJgFh71XJTJ++MP5pkyV6E6i7HkRGHNMWGBhg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-arm64.tar.gz";
-        hash = "sha512-UTFBQwNFnZdSvvAiyJ7GgbcFluVEVu4cePGKUvuSM/vz/bGLV9AT0THxIfxkPY9H59oBSFJflamCqbdKxYqQEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-arm64.tar.gz";
+        hash = "sha512-ju1sirZA8Gw0+EhB+b3wQMddm6SSb4I84s9WzgCcKpwR95UzLFWblg5PRs5Xd9OatadyJ07cQoYB35603wE2hA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-x64.tar.gz";
-        hash = "sha512-HydG02hO94LEMI4FbnCek2GALgguQBr/N2CGgSUAmoruKAP/PuuHWH3GDHZuXcT5v9YFHGYKhWAsyJLDH3IlbQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-x64.tar.gz";
+        hash = "sha512-ZdLqMaMeL8fmd6rXrISkL4Xdg4PN2QYPdcRprFU6CPzhjBy3bbkqsK6EUFxyJ4/VVWj0bWWV5qEh0v2fC9Ak3w==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-arm.tar.gz";
-        hash = "sha512-aoAd7VQQotuP5k+iNBrJxHs2lZ9q+1aLz/x3nTeXMg9y4cY6BL/DK4GpAcZuwxvSlKmAt76NrUsIcSrZToXEqQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-musl-arm.tar.gz";
+        hash = "sha512-Fd4o4BaKLmpu2+r4L49rwuBvyWAEGrlQiszs0f7/0B2/DV+LM2ZYwhtGyVa2nHKzTd2QR9FqPaJ7nH1uBjIPUg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-arm64.tar.gz";
-        hash = "sha512-JQt6kB0GhWjUJHW535lxtyYpjitm8HoO7oahT/EBl0M1eSB6d6zZPhJMXMFp128IfJrG/1/O0YIQY6o2yNz0pQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-musl-arm64.tar.gz";
+        hash = "sha512-5uWNebxNBHndnbr57sWPPhHC+9V08RjER5yGlaO/+opymol1E1ZIk04iIOjZ8Zl0MBs2JO0gGGKZT1mZSvCTlg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-x64.tar.gz";
-        hash = "sha512-abZq6gUzmIjurFIyeQZ25NMFwyiBRSwAVIVBzpmCOV+zPnv8IkAHR/bJq7kHCavT9HAkmVPHbaJRLmhVcyxW4w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-linux-musl-x64.tar.gz";
+        hash = "sha512-8OOBYVxxMGcVKDSjR7N44VdiPErtsIRgW4m2IzA5JbCsqc4aaNTBAW3f292WlMx7CSXb7oSbaoTvT+dPS+RX3Q==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-arm64.tar.gz";
-        hash = "sha512-H+foO0cDfhdWEVBPCyOKGNlVieFBOiLqRN5D2KW//Cg7mq29WyxN487yQ6xdAWfyx10i5ecZ7OpLnghwfKEFCg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-osx-arm64.tar.gz";
+        hash = "sha512-D2njLlUQf16CPTgQPiTaf6Qnnu2nuUhRyIsW3gLArUyy2ai4xVYHCaAxbRjsxcYYMEmsynfN31o0mPKNiAblYw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-x64.tar.gz";
-        hash = "sha512-zA0pqFGBhsowA+/pocyb7evJxU3sUVc88go/vpaUvfOEyYZciqBB8qpGkcDr9DHLOHh5bojs0X57v7RrPNI7hQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.114/dotnet-sdk-10.0.114-osx-x64.tar.gz";
+        hash = "sha512-F4ABIM/1PmL+MDPkJn8TBm3qFbfOpABy4Hy9YcV8vnZssZGRq1TpupmLuisY2TRXiKqXpfqZHteAMjFjrolccg==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
