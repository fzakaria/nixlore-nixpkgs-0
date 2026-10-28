From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] dotnetCorePackages.sdk_9_0: 9.0.319 -> 9.0.320
Date: Wed, 28 Oct 2026 16:14:11 +0000
Message-ID: <580113.patch.1e55d7a91c57@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/1e55d7a91c576d6f4872dc83238c53493781d0db
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35be3fdb674712592befdd51637effd261a63b1f)
---
 .../compilers/dotnet/9.0/release-info.json    |   2 +-
 .../compilers/dotnet/9.0/release.json         |  12 +-
 .../compilers/dotnet/9.0/releases.nix         | 410 +++++++++---------
 3 files changed, 212 insertions(+), 212 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/9.0/release-info.json b/pkgs/development/compilers/dotnet/9.0/release-info.json
index 9670ef578ae9..4ddba6ab9935 100644
--- a/pkgs/development/compilers/dotnet/9.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/9.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-LlXY5sVoEyU9LcscjJnGFRfwF47ELKTtcF9b5G60v78=",
+  "tarballHash": "sha256-Pv1Ewjv9hjBepalITFzGN/dMEvHrkUxJcwcQnVtSjtc=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.9.0.121-servicing.26421.1.centos.9-x64.tar.gz",
   "artifactsHash": "sha256-KLUkQabxcKGybQWcbtacOkMFTjv2C1tC4BvShw5yNew="
 }
diff --git a/pkgs/development/compilers/dotnet/9.0/release.json b/pkgs/development/compilers/dotnet/9.0/release.json
index 9400ff205b33..e7cae5b46835 100644
--- a/pkgs/development/compilers/dotnet/9.0/release.json
+++ b/pkgs/development/compilers/dotnet/9.0/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "9.0.21",
+  "release": "9.0.22",
   "channel": "9.0",
-  "tag": "v9.0.122",
-  "sdkVersion": "9.0.122",
-  "runtimeVersion": "9.0.21",
-  "aspNetCoreVersion": "9.0.21",
+  "tag": "v9.0.123",
+  "sdkVersion": "9.0.123",
+  "runtimeVersion": "9.0.22",
+  "aspNetCoreVersion": "9.0.22",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "b5d519a74f674c2a57f3e064b45742e5e4e1117d"
+  "sourceVersion": "9f04b57d1366e21b3178648493d6edffeff2216e"
 }
diff --git a/pkgs/development/compilers/dotnet/9.0/releases.nix b/pkgs/development/compilers/dotnet/9.0/releases.nix
index cbac5758a8a8..3272c25ca7f8 100644
--- a/pkgs/development/compilers/dotnet/9.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/9.0/releases.nix
@@ -11,28 +11,28 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "9.0.21";
-      hash = "sha512-8y9/RDs9kJ78OOIBzKjVI1ldsyjVz7KKDw3RRlw38iCB0IbmUP9n2tnJeSTCcF0Rp8m5PNcunfOxQew7lrGacw==";
+      version = "9.0.22";
+      hash = "sha512-snWs0fwNH6lifDVwb+7eOygmNWfeKuCO0zkSQdX9+qRjO8ELSwJsf2VJx5O6EOfwEDjJEQQTswM2Xf7uoacQ/g==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "9.0.21";
-      hash = "sha512-EexTuiEyHgOvfmyxfTpmzc4LQJ7ovyuBAr9mhpjcz/obqmBJ7OvzoVC1eH0K9HuobWAImgqzrpJnQaJ9W8ehDw==";
+      version = "9.0.22";
+      hash = "sha512-eCPoNbW+IW/Uqe3yzT79+9YhCKuw4bTZGn3rVrhaBrpbAqPrrIf47UHRU+zcdyHqWHu4QVY1jGgCdSqpfJc71g==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "9.0.21";
-      hash = "sha512-41jpb9nU922db42R6WzztXGnhWbAGDmPrnpLspe6XREAAY7HHWoEzFMLK1Rsjhwbb5Rf49ACgEPEiNoTegt0ZA==";
+      version = "9.0.22";
+      hash = "sha512-BSfQ87Wahavupw7Rv6R/d1YL6gzNG7qru9fPw4Fqw6Nxa57izRpr3hhpDEAyHhHfi90QGuhnvmls+JWTctRrbw==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "9.0.21";
-      hash = "sha512-YRHU4joKFKQAtsFn9bEqyyr0xm3oEUCXTfHPXvvnb321al60nYdQfn7/6rGABpnaHFYGV6gP3OVK+MsmgdK5jQ==";
+      version = "9.0.22";
+      hash = "sha512-bLrEiszvMc6sfL+rwR656xXrF5fW4fgdN7WceY7sFgGGeRPVnI1XxEBcM/ud2cQp2hGAWpRePqqdZOPsHTsJog==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "9.0.21";
-      hash = "sha512-naOky6WEtfLm5hgU1Hpw6NMcdc9ZPSy5K9F9yc4+2SM0t+i6oPp9XDSQ49SQ7Xb0MdcZB1fytVo254HAGZsYGg==";
+      version = "9.0.22";
+      hash = "sha512-rBO7b3jKKiBUzYX+WO4hUCp+Y22vpPoKYv1PdnPY2c1Qn3JetSamB37NbAxHZcgH1BDUbvHBUzt7xYRloyFQNQ==";
     })
   ];
 
@@ -40,118 +40,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "9.0.21";
-        hash = "sha512-8qzJy/Y/34RWCsC1YSmMkIr4lYlBQLUx2tjCCb2hAfD65/PvP5lpwnUIpBM8T6qLpbxKr+gd8RSS92vdg3/5Fg==";
+        version = "9.0.22";
+        hash = "sha512-b1+VsAo2Z8LOHgmwCIllP9b0LKkC4uwdTVfJX81mI5gxKJYTJe+qYz3R4wKOjjcReAhQOd2JhWRcXs2AHiN8Xw==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "9.0.21";
-        hash = "sha512-4zoScmZFSF2fjCZV6tqG0i9IG0Eh29bwtYJQGD2fWflHoAlYqpnfiU9mfbt6WqpWAEwkZxcEgpcxUIp+XYmTJA==";
+        version = "9.0.22";
+        hash = "sha512-jRXhhZXIJPMYii57gfT26so6CYbvd7SKtqfCT0lO4v/SRBXJ5Uy+KXun7sYl+EEsjcnbzUtM2g4ye773EIm/ug==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-3+QfqhYlfEQfnIiHvuW1wTCRgv2NNB89cLIBOluafvgkxTF0a9Ozj1MreM1yZkvJx8uScSIW2ApLUG+65j8pCg==";
+        version = "9.0.22";
+        hash = "sha512-/EB7zMnrrlKi38GnDZ/+ijwRxQyentelc9xV6TPKRubRQTiQaK6rEcn79WHi7y37jw1ybXRhWVwZarHRZlVxTg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "9.0.21";
-        hash = "sha512-UhKgcb3jk7pWIHEwIEWdOyj9mBDhDiLagTFQSsS9z3tmwGQvkMU7aAUfh20zXN3ny6tgsTU647P/cWGXDiJ4MQ==";
+        version = "9.0.22";
+        hash = "sha512-5onPGniG4frJJ9SbWj4xdlC5qJwQ4f/MZ+w3YurkZRS5JGVWd425wBYDog41O/SR65xPFNufhnm9F6pNsmdgbA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-BUJuLjWhjVS/FBBeNwe2EYE+N2PncRBkpzi0iG+3IpkKbt8cZt2WICtqvMjdn+bJlS9/LIfuhZplN2Gwmneo8w==";
+        version = "9.0.22";
+        hash = "sha512-jx1qvTtMvpsFLj4B2JAfI4T2l1NwgipG1RTWA9rufCX9uikqKxMCdVWAzgqDkigy/leTL8LXgaNlVPy10GWqJg==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "9.0.21";
-        hash = "sha512-OWvpOA0g4ZD7Fm58qHqsQoUkGQ6qf/2ArsucQPFIlBcE98750QALAHNSanWzgX+7kRrd79ZzbvWlf9CF0oma9g==";
+        version = "9.0.22";
+        hash = "sha512-jfKAoQFrOXZsntMe4vyqkFmBsT53sh3wfNkmLI4zZwURMOvDiaRwcpa7yEDWkMYqNjjZblkGv1/mFlqqzFWdqQ==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "9.0.21";
-        hash = "sha512-tQQ4UGQJLHD4RYL+148wz5dh1dj3cEQEAX3dIvbNcohTUKxCwQC0ZhfOFVm/KuwG6MFThqs05JK+f90lPlwwmA==";
+        version = "9.0.22";
+        hash = "sha512-eFiujv3GSHh7x3OpQ5WZgOWe+VFHXJvSayhz+aF0OdMRhUBw6H9s0flaR8+ZmJN3n/80tJ4QsKLBegHOdH5/bg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-/9/kE6U52VuyR154Lzire3n157Y0ELHAvlb15VNXu9MoG1Stvf9lXRmMHGig1lgpMdC5RwGuaPptuwyYeT88eA==";
+        version = "9.0.22";
+        hash = "sha512-wnz9HEOP+WyfrIZrMTSJWXG4NCxd5UAE2UKsUEDzpKlWeTH4pcLafJkBff5Fp2OKfrwS6wByp1bw2wmgGOUIXw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "9.0.21";
-        hash = "sha512-cKfkxmakIgAHV7dZtIA83301prXInqJ+IbFeey0xyxHss7yP6dV2iTiOQZE9fff8X2Tejnel8Nu63UR2+cmTgA==";
+        version = "9.0.22";
+        hash = "sha512-VZhRwXaGKv8MrB4M+U+L2rA9v6Xs1eKS/ij52/+at5I6MZVhtpCDY9wppZ+IUZoXGsHw5QJmU/R1kqJcQZrTKw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-4EpDPOUovECWFEh46pt/1MbcKdqCvVhpiPa45mkAopRdPHszekcNr0DXcfvqSXhFy97qafQUuVlpYzzd0Z8aOA==";
+        version = "9.0.22";
+        hash = "sha512-JwDM52+mTlmAx3bZ7leRIWkJd1eABF6pLfl06N584vuW9AXyKp/hU+I2uFqChY9kFyX9tRoLbg0YQG7Rhj4tqQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "9.0.21";
-        hash = "sha512-MCrWNoH6iBO0rJEYsRuaYCyw6/YkUpfK0lPwoyjaj7LSS7xZnC5eKRrE7zp+25DeyJBxLubqUpQ4TDvpxVR+dg==";
+        version = "9.0.22";
+        hash = "sha512-fueQEw0gNeeuyuurvWBF0m2iPG4XVIDIyE4WIPDnNVXU16mEv68TAyhsfCe1qEPt+bgAfkzA8BFFYsBebeKpHA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-kFQI1xzuGE2SOSsMnGrRjmncVwjiWlIMq/eATOhKlz8HtASgWTgVlaje3YkZ9ZBqBbYmfLLbXwm0q1C2is9D4g==";
+        version = "9.0.22";
+        hash = "sha512-JnxWhAswvbbTy3Gaf+BUIlbc4uJdYhRE6buv767UkqRmix8fTeb+zRg+taTpX/64MK8LrBHx5g1Fps7hE/j4+Q==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "9.0.21";
-        hash = "sha512-Nu+tQDWWgairW/BVDkQtKwhSKRXE344QmHpomkMaHwC9cedyemuqDrxcgGFOnCZoNP7eSGXmSvaunRL4UxSIFQ==";
+        version = "9.0.22";
+        hash = "sha512-7eXqKT9PPd7rApRhr9XE7hXHJF8uY4L0RkVLX5rT6P+i52tsk8iS+Wy8Q75xEu+o3KLt1KO6m3tf2v0JG7Wzlg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-sP/jSquG2V1dInCsSMOHupV/s6KWxaj1jjizquGmSDsRYNvK+T9oeRaOwQ9ISc603ivCxMEL3qfIDL/Cc600Hw==";
+        version = "9.0.22";
+        hash = "sha512-2IzpLs32EUztz0Sq0PN5LXPNHP6dpXF3iP3C695UZItq5Wu02AcrNpDe7+ujapXxMxUNE+yjBlf3nkAwu6i9dg==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "9.0.21";
-        hash = "sha512-lZglZEe4boiHN2TqRhgmJk0qbJNshE3FEerLYTNViVyCplJsQ/jIeewYM2vHQSMoJPn8h0SHF36dX4bKM6NYOA==";
+        version = "9.0.22";
+        hash = "sha512-Oo3iIBwU9U7urD3+4crcYEMe8DVH0yfOCWMzWXK31zOzCk2euTo9yJqCpYCNgbdit7NNlEcZ7TH5mILQEKZJiw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-zu/H6CtWmzEuRg1JwxWWPr5rHyI4jTlBkE4nqYj7vbM72BwPt6U/6cL8B21PPBolPPdrfeGLNWs3SarbtAp40g==";
+        version = "9.0.22";
+        hash = "sha512-tazYimRKRb5HiMu7eavB8la8fqWGL2HteQZ/xexcv/6NrPQHsD8D6WZipFuXAhKMLXd7PrdkuVo0OCw8AzyAvQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "9.0.21";
-        hash = "sha512-Xb7B8HXS1muSgkJN9WmeIHxphRNkNLCWPux9VuktY8Vnbd4zMRiG9x9T83os29vrruKUO2DYG4A9Qe5quAekog==";
+        version = "9.0.22";
+        hash = "sha512-hUzOhkENoBftDkgx5ZESlm3OcsQClFJ0uRq3PdtCFTI+wbv+vhy+F3isl9/Gjc+SurRAkPtzZlpzLCZzxhDeOg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "9.0.21";
-        hash = "sha512-gq5MlnBxLh76TLs9MHGzquNkMj9HEjNoAMZtxbHYLr/jmEd6St34hR2Hncw8Zu/kaiOgPJX0843iGfuxDsQDRg==";
+        version = "9.0.22";
+        hash = "sha512-XDaIz12Bo5aVvT3AUmFheT+S+M9epOknCoSzENVj8a2HlkCiA9CZM+ZykrUodvd0+H9CqXFtPMyiRV40WhF+Gg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "9.0.21";
-        hash = "sha512-bDSq5FMEr+SlsrcGQLem65uaF9YOiV91sciQxwSLhd6yGnOkAoaam+unznGz0+AeiPwG/lFZNNr9ZAMNwOG2hg==";
+        version = "9.0.22";
+        hash = "sha512-t8+ASrnjxPThtKgit5VtWutFWJj0bIMaQpMBmEJfnDB2o4rZXl2rbl6AylyReLQYoDWaQeltjGkjQqK3Ug6J+g==";
       })
     ];
   };
@@ -160,361 +160,361 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "9.0.21";
-        hash = "sha512-jdtsgZ337hTQmz3KU3+eb9Wc5O38BvwCeuDFX3Cuvxm+FoLYTeUkz56wgRGHGSjkkaI8T50u5OwWzMofszQvqg==";
+        version = "9.0.22";
+        hash = "sha512-+70djNYNNrdIeRwFIHKBUa9rOvYoqts9nMEk5MYXBBEt7cJeIbd2fJ2UScbpx3lMUPlB8G0Wt5mpoYE41ec1cA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "9.0.21";
-        hash = "sha512-t+WAqgyC9u5c4PWbZddHNHz+rHiHfzfd2JYB9hQPpjGUpm4jh+5ydn/Ig1Nbkj2pJpxRagwgojKqBBmxyyt5gA==";
+        version = "9.0.22";
+        hash = "sha512-9BduTMj6XvHpAo+gL/B8XzhjN3yxcxwCRqYqFFuUWUTPuCgNKZyNwGJwdizhiaoeGz+J6CryDim+uaCLuJ9r0Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "9.0.21";
-        hash = "sha512-gAPEG9Z7jPN7pkAQVGbW76pNQrYnhE/jc3aj86Ht9czVHQNfgkDHmQSq2FkE2GwPSzPIXmedE15p9jEiz+dd+w==";
+        version = "9.0.22";
+        hash = "sha512-7fEvQuA5ckEoGmIR0xQogOiBqnrj5xsbP9Jb0nga6Z/QJVVP6oJldWiYWflRtkkztjuapK1B6KvSvIIAF3dQSg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-CSjetjSbCQB8CkYrwwaB4s0L0h7DTcPwQX//lu7qpGWfItNIzIDBHo9o5jlQgYScrmKTkUcrhZjsC12ZiD2VvQ==";
+        version = "9.0.22";
+        hash = "sha512-jcKvg2PQzdWEU5ljEHoYnv8M8VMwRd2FNK8LSkkbQ5bZuJ+xZDlNKReBmXY3TqC35BbMK1RNBwOJ+sY4+u75qw==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "9.0.21";
-        hash = "sha512-d0bkkyQr//RwDv5NmjUmtVMjWLJ69MqfWnrMy2D+wjWige/3qNFctv6Ft9l7FiMHh/83Jj4DH7FPciIruzgsIQ==";
+        version = "9.0.22";
+        hash = "sha512-BeW+hxuZIHCVQ2J/PB+r10G1eWOgVG288M4CHaIqybonhmrAfBOeZacLeh9YUoz9On4RVvBeTS3QrQlrwY099w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "9.0.21";
-        hash = "sha512-4V7NxPZ9pDkG6MC0xjo8rJJV/Jwo54hBckhjwLd+hOl9Z+7/z+ra8Vl+qGEq92s7JNhxsf25nrfZ256+symcsQ==";
+        version = "9.0.22";
+        hash = "sha512-l8U2r5WY4iV408rLv6JT64hf3cug9t/4HQHdUyKsOGI5blC9TZjRFWBDEO/tIqYBJYfFTc/XO+v5VFfB7xSiQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "9.0.21";
-        hash = "sha512-nFlpGYydxB7IbSwkJnw5ma6o6tbGgFv/jbGl2xDFY0ABFyD6LVtya9+bLNyDzB+tqdb2/11I/0eaSejQmOl96A==";
+        version = "9.0.22";
+        hash = "sha512-hrKkJfd8pnZw1FteBKXBZV7ZocBI27zG1rF+AOskarVUruoWLfhJRCP0cEmkYMJk4Jj0YCfk/05HhkaRHhlFXQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-EQ3yT/JO8qK4dAAuNjY4qZyjvi3c3wnQzx8IpRcA+1hpdg23V5oK1V1Hi2R7QfniTw1N2CL2gMWhtOUBlmldQQ==";
+        version = "9.0.22";
+        hash = "sha512-9qQ7uEpHlmyevFiLcPahiW3LA9teZTb2k5qy5xMTyE/xALyeo5hZ2ZCQ1gZfg0QUGuDviVnxYg2dltXRbsEy+A==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "9.0.21";
-        hash = "sha512-ekfH4ovmoKRUIKUA4GZJ1Pu2ntnVXZcdRCrMWYZA4a8pjPqYB5g6hzwvLv/Mo0+bo/+Bg+lmPrL+W2YalyqQVQ==";
+        version = "9.0.22";
+        hash = "sha512-smR1cG2Bx1FXZ7Vs2zTi/9er5R8gfFK1jGNFcMQ1tVduPZ4KDpGv1ppcflyw65XkKE27EsBjsfXjmzK+FJMB+g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "9.0.21";
-        hash = "sha512-uOlfI7n4Hi2Ay/XmUczFAcrl8B2pb+d508R+Jhj3O4TaKBvxq3V+ZmdscY1cfqVkV3bTRcqsUhjMKcfDvJoWWg==";
+        version = "9.0.22";
+        hash = "sha512-720YrHLOMQjv38WjJ+ZKb0lz0WBDvfGz5UZbxwyl/5gppuEx+YSuXq94GYrvYU3PMxBPl7ivJzqDpITp8nAg5Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "9.0.21";
-        hash = "sha512-Dy3yCGAeaWHBf/zQCSKrLtIs4ue/ejxnjqfnRjKX+EE4UiPE2zumFvZiKrQ9wztArzOHGU74R1467gWNxz+D8w==";
+        version = "9.0.22";
+        hash = "sha512-f6zPJz45iWkeKmMNRwFOF8FNpiXIpnplg0ezy7DH3NwakSjELkbHpbIq5TMGXManAP6esRjcGJPKurs0jPiLwg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-suTLaF3+4qGnSQ9CYI9jxb2A72fupXkELs0oiLWIStHy8VWEsAbl8g25kGPmp6zQ64Ooi1rI/nCpIL5WqnQdYg==";
+        version = "9.0.22";
+        hash = "sha512-/26ZC8HPXTicyTHcy6Gv48deXA+VlVUBODxMm5wf9E/avMUTEDf1WsR5F7ddqNkIYOgcNUP8e8+0s/Ks3gPerg==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "9.0.21";
-        hash = "sha512-dTNEpIKJt6nGN6FGfrOatruDmA8unI1k175R2BN0C4Hk+LnwcL+ZPuUfhQxRKyLtAvmkqZj2+ZNEv1sWuRr1Xw==";
+        version = "9.0.22";
+        hash = "sha512-mi84g7YrJGo0eXMf5PKsAqE1SGCHjXNGli1xjePIZNu0ZsRk00gD8ABtCaBspC/sPZlx13cy/NGjHKmftQm+FQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "9.0.21";
-        hash = "sha512-SVIqoGqFq+meW2pLMEFQCoaTZrdiT9k0iaXRSQpfQvWHPKuoPXpptKWKgloG1zjpixDJeh5qSYivhOtpVfEdzA==";
+        version = "9.0.22";
+        hash = "sha512-42cEtBZeQ7VjuJwUE5iSXXDVDsNPCHEDXadFXgc7vpJTzD6jrCiiWN6Q8kx142G3bcJ3xGd3YJ3OtyU46AUKGw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "9.0.21";
-        hash = "sha512-aIK3cC9GOErpVS68wqEBCNkESJK0ekYvGbx6TXLFUpBpb/9cLo0jQmFL/5Vpaf2qc1US4ih7caKuxfxJsPuO6Q==";
+        version = "9.0.22";
+        hash = "sha512-UzFkdoiKiJCsvb17BoNF2ljeRdpwTwO4hZ+ZiNYqXcoiLPRniiXzjk/6+/wNfNrUCvX1xKs0s7+b4NrqFaXfJg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-GSYVs/2fmKVDIj+DVbkIBkciFDYBoZ1WkJFnI9gdqivxQSo0GNGFTxh9Y3GH9RIwVHglGL5fd8iCVc/gDWpX1w==";
+        version = "9.0.22";
+        hash = "sha512-lnu9hH+ykd66tppBhq5DY6TJ184cJzFrx2vxXxEGBnIE03Bm0CImvOAa7Nn+FyjkH2HaFYndhtBLicJFUVG4Yg==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "9.0.21";
-        hash = "sha512-xBWYut42Fs9i6IWOLDxRShJ1+c0mDhhUo7ONLUrDyOOjwZa33wltZZGMulY8kuQATlbqSbcvz3yitRY28WPFVQ==";
+        version = "9.0.22";
+        hash = "sha512-kuiOtQ+OO4+M60Yw6GXvmdUGIEkZE8lEpUC/rArFcY/mxmLk7M7fitCkbPc9PYlnXwJubrGq0cu5jOGwkrGjQw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "9.0.21";
-        hash = "sha512-teYZzfApq6JTpRYY+JTa51HPvI/brM+XuueFcq962Zt5tbHnlmMYHD0Wq+jTtT0fTzThgxuCLQ8YpSfysXULeQ==";
+        version = "9.0.22";
+        hash = "sha512-at526lJ7iNoi4XU5UlrzOaYDTYxO4lPEnByN1AT8u3NfRP+tNGZ8keWznn2gyHSVsj1fU4oiyTyCmaeAFxCANQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "9.0.21";
-        hash = "sha512-9sM58RZoNSPY/jkAEkkFpXBdl4exk0L46e6uPK43axQePLhGufD9/NiJAh94+GY6ULdeqrweVCAF0+U8kQ33BQ==";
+        version = "9.0.22";
+        hash = "sha512-H9NcS7hm3QoHX2lQVFjJhs8tCXY87K3pwFW24uOdEV5sxsrlGT41+u6hYvGdIXiN9+efBfm2WfUlS43NRBdp8Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-2uv5caHd5DGzatiMDNNvUkKpNeN+r4iR12nHVmT/eX+0an8FgDJ1TvnTzwXyrAoct55AlayJRQBZ3rzlx7qI3A==";
+        version = "9.0.22";
+        hash = "sha512-S/COjgW0eyl3A9vh5Diw5eoybdgB/eqZqhjfPlah6Fc21YOWRTMf15YHxhyBl+tB8kaA5JLyp8UDFXImteJJaA==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "9.0.21";
-        hash = "sha512-8BTuP1EF4C9ipGAlhnaoGe3avxR+blbkOD66K7wl1dR9Cft/5q4dIvgwpE0uHV3h7ORQXaPQ1ufkkGaTPunnnw==";
+        version = "9.0.22";
+        hash = "sha512-n/MKVYqHMTZ7REqQwZ/Rbww40D5AJt/tluLFxtpRwIKL/2lEgheMiQx+7GsA4prnrQx5j8WfuQadio7CNeVNRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "9.0.21";
-        hash = "sha512-MTJotwzbV/pqi1Z/OidEHjE4wfuY6IsCPui4WerzAccN5owdyWV6emtEb4TYxHlLx14YdZwBWN8E78OtuV2kxA==";
+        version = "9.0.22";
+        hash = "sha512-QSo/qjGM0D5mNhhTkjXrs0FyD4C692YSBhH7AU2Ly61LqM3/Z55A7QWNJg17nKPQkIPdW5on0XDKBXBdFzqWTA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "9.0.21";
-        hash = "sha512-KjjpQ1hUnkQ80RAxOpMDS25PLgsjgn1+ioFg8tmbTlNyowK1F4JyVZ+6g2f5LLt0w49ovF7Izyyqlgwm7edi6A==";
+        version = "9.0.22";
+        hash = "sha512-ccweSXM22Gi5lBedje+oKNnFiCi3ZQY/BHMa5XN51eGEFnH76zffGfAyG5EhFMrs7sS/nez29f5QRWIAoIZExg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-rwjIF5XaWVBbvW9OU1Shg+yX5hanGG+AFOJ8Kk9zQ5M5y0f8NfqKu1hnSWP1VpnTMt5Au0BjJ8RiOojjXhzlKA==";
+        version = "9.0.22";
+        hash = "sha512-589EW948b67EOsGp9+MHzQNrZZjnInI0rMg6U4gvqygn5PGLoETigwLbBATZXWd9/ryF61YFU05QSdibyUyLng==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "9.0.21";
-        hash = "sha512-an9HnU4nSYammj/rB0HJV6fgMbVqEIT4yEiVhpJtwXcqjqVIxdRIkPD8F0EFhWhyNmsdcSUOVVgutGAEzotnVw==";
+        version = "9.0.22";
+        hash = "sha512-dEut2adIRs9oJuVZYtOk5yiDS3fuLHXJCxQ9u8MesFzFhuNh7rbxM4AQTzcFoFnEvpQwqBxV3JmqgrSM7rwsog==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "9.0.21";
-        hash = "sha512-u1bBPA7W6foCSscACrFSdNO6iWoOBRmp7u+RKgz58eJMaKx4uxYcF3JFEfY+ZjR7pAu5YGPlC7vpWVw//DCTog==";
+        version = "9.0.22";
+        hash = "sha512-0vYrC2lHICNPs4TtsXcJbSLkkY9ALPUmdmlmSUUvlrPCNXw7VUWTBDAy+5ScsEvM1VTxgh2LrGlXJY34mOEPxg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "9.0.21";
-        hash = "sha512-S1Vk8zfcb5sNEaY0kXeBlXuZhNZ2u4LoqHV/hOLk03uhlrc5B8e+efgIQETyIhQ4WkGS1qe3pjJIUeGuF7UNDw==";
+        version = "9.0.22";
+        hash = "sha512-BrxjCW58J3yUd+v+RAUKkTlwyEOqkQCefaSlAcTFCGo8p5JIMe7IgJ9JV+oOCaNRX2eAHZF7CKktyovIim4KTQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-hrnzKs/VEVs3P+Kqhlxqs4I1MYJnj4UdLBlnv9jaPNuJXmqy0CAkaDr+KsBAGu8IE+MbdtvTyh9W9+Uv+vPeyQ==";
+        version = "9.0.22";
+        hash = "sha512-Pn4n7V02dQogBgN1MX+TwcBGO3gGWFgpszQNGF3FoEUmCmp3FoFbxbhaxp4hoszgNmB44ifO4/hzyAYKqgGaew==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "9.0.21";
-        hash = "sha512-caenT/OZEfa0ct00vTQKvrB1cVai9vcHEt/O0S9IceZdrmWgx61lpNloQuXmy4tFPqtHQVtZZrU4mO99AQBR1w==";
+        version = "9.0.22";
+        hash = "sha512-ypeRB1duSXYVpikYamGrs73yTOfbE6HiEqXgTJSTNKvfYJQ0DOfNdGH41xGDwDaAX3v/CTYQvpdWNZrFWFtw4A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "9.0.21";
-        hash = "sha512-3W799kNaIWwBNgbmznTKI6mPFXb2hUi98zQFLXaMgFcA5z5D3euHG7apClasjHZhpUKa6hxpy4Hp/IjhyX1xUg==";
+        version = "9.0.22";
+        hash = "sha512-wx+jnNBdS+wP73Mz8UlYnxaClg/InZt3P75YvoGq52S+OzkEl3GNHCZxfNpZE4PTt6SajJyh/E60+S0dRPNT2g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "9.0.21";
-        hash = "sha512-rVdi92QPj35cCE+OA1qoRMF9gxRLSnT1sGwNbzytAOzAZh9V6md4vVxvMy6YMZbBZu3eKuPJNGxfeaIIwYeNXg==";
+        version = "9.0.22";
+        hash = "sha512-ZfP8ipaqPnCSJPuwc1pn96pqoHbCOHuFkc6GbZclwcqn2t4C4MHZ7iTqYeIXQIE79tfH2dfNxUBBBxy/6dVC4w==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-AtHmnd3c/QGQWPhMgZ202WOc+DzviMAHUHjmFkiMJ+4QqeWTLiRTnD89/sAbpEisI/M43etV+ExPuZorkKdkTA==";
+        version = "9.0.22";
+        hash = "sha512-OHbfATmzcHMikPXRSe0T+A6Ehu2nJiwKSQBzfNKVMUlnBXoA3iSCW+8qBn27cBZNhu6R7+7UqJHLJ1p+uPY5Yw==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "9.0.21";
-        hash = "sha512-H5cykB7hyB1ZEM/rAW1UFA+rcIIrFmfc3nLFzofmt/xCYAivzTAjidWcb5I7yvqbmn1tZE2141g/TP9RtagVFA==";
+        version = "9.0.22";
+        hash = "sha512-BO97ZPiwqp2xrMYhJwgT88E9rukvV7uMuhYeHn+JXuK3bgy/mOOQyMVczkm3+Y3uDIHMYiPCEJKXhlZzXtdO7w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "9.0.21";
-        hash = "sha512-R7wHGfbigm8oheRJakQ5eYnDOxMsZC8SYtNJVPmaUFi9GxEkv7NKvPyIkikfrGo+myDmZUJDNhCQTQWKUh7Sug==";
+        version = "9.0.22";
+        hash = "sha512-omJvacxI/OAG7jbQSq+WUk7Y8fCm2wiFW7ahwT0ry8YyrAujP/PgawGtkZCCT/dWmPASetoGogUu2H5yRc2s9g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "9.0.21";
-        hash = "sha512-bq3oFRY9b0TV5kalzxjQYlbRxchZ8fZACNSo+m4/91n3zLQjXPZ6ZS0vOtL0SJT7x3R3bsNh2V3da3ukz+L9uA==";
+        version = "9.0.22";
+        hash = "sha512-tCgmpEQryAOGHmf6Oj+4Jg2XsjxWEwxjTfHKdHld3AxAOdD51XonAhZyx63czCGnUev1sSvGlc/xvBLI5vocSg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-ZbKr9l073MLl0svNwxGyypXIfBu1INCBMTz9ShzTxk6NuIWDNUQIctlhRS/9u5YhgcmdARaHKCSQFYKB65HC4Q==";
+        version = "9.0.22";
+        hash = "sha512-yw8TI380Kx/I/izbIIn/eb/J4c2R315HRl/uwJ1/oj5reLRyEOXf/wZKN28P6REV90ARwND0aONLehE+gLdxYQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "9.0.21";
-        hash = "sha512-YVKv2ye8Cyp3E3K4Kj/NYA8qpoQz6LppKg62jHD/N4J8cj8t/tLJYffeh0hsZUhCP1Ydxv/Rxnp0+78P+Z4g5Q==";
+        version = "9.0.22";
+        hash = "sha512-Uwy/+GShRRWYzRvmo3NbapANyo5CC6NJWeTZsRCuQbsrRx15eSKZkT42O8arRSHaAvrYDA/uBnv3JRdnhsLRCQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "9.0.21";
-        hash = "sha512-0FzT3DglqdrDWEvdc8z7fVvOeu1LHlnZ75ZyhB4yG+G6XKyzzGt6CZEjoBe/zocYNxAVeRIrfE/ZPIY4gsjaxA==";
+        version = "9.0.22";
+        hash = "sha512-6Jlci1/fOarVqkn9dK/ESaz0e9gg+1PYpk//ojRMJdbL9eaT4RZQLz1IALloKc+WjLYIdED/Uj4CXMtEMyDHoQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "9.0.21";
-        hash = "sha512-74xZYPKQSBvf5lXglqGN/SVoxnFIVG4WCNZsBbAnjY6tvvyRJMVW6s6WPSvGij98x2QStRed7Y3vd0t4+7sn1w==";
+        version = "9.0.22";
+        hash = "sha512-lQ4B9IjWCa2OQRyZvxGd9OpyRvn5GBvTTrDO8CYpB7ir7zD33beCluAdEfvgOel5qmgfd32mnPxTiXvk5h1s4Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-XuoU/nRlMlerRDa7NS/G3V4AjNlD+eANZO02nrpaR2H1AqVR9wvimMjeW0Zcw0tGLJ8gL2zpmhj/aQiMzzI1tQ==";
+        version = "9.0.22";
+        hash = "sha512-PgDEC3+8AoFt5/nkcAAbFhZYUnBDx2eGJgu8FdMavH8gR3qMkX60R5XQSQOyVt2MFKFFs5JwHkJVhAj7G4QWoA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "9.0.21";
-        hash = "sha512-Z7fuSwQqWzEIggXpQw1c4lO7LVCoWx8Ih1kq7ZNa6HrZwukdy0CJzKz6paaLstJGhMVnxmDrUG+68zwLzY82OA==";
+        version = "9.0.22";
+        hash = "sha512-CVQDyaCHh6qyymC7+YdE9AnH2MuZOyZM24nLFY5Tin8hz5HqfLDEdgmQj/KaVar7v9sLn0ZVI2B7gTGeXKFyoQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "9.0.21";
-        hash = "sha512-UwKYfaiCNn+DfNSPeTWOLDkaTw3Sb+igh3dqpePo28Nrzg8KxqPl7Zon8ALmLy/R6cwSwjUBHx56lrAt7xebVA==";
+        version = "9.0.22";
+        hash = "sha512-uMy1uv648FtnNGrVAwi8Kf3XwL6FUQaQLqjgLkE0rMcHOY7+QfiDuDgaAVzZmcZBlbuQQV/QxHdJQqoK/dlaWg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "9.0.21";
-        hash = "sha512-p3USODvt9lIKBU7GCEB/HidLikl3HRIHIDkkClHrHs7hYNFA2vSCv0rjHgpB6BxWMCyLT2bTt8sy9mEw2JY0mw==";
+        version = "9.0.22";
+        hash = "sha512-MsyRARgDKzQ/s6od2UUTiHdmL9AuoLaJBncSf2ikZZNTj/CmbZs96cHyyVP6fB81ZfAmtX7LpXhJNmNhdrhaFw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "9.0.21";
-        hash = "sha512-tvJlCcGBQt6rg/Ia1SsJIaSxOOatoetlRUTZdYzQCc5pIWhx93GaJKSr2YJISNEOZVE/NNI01PwUe+YLCvGJkw==";
+        version = "9.0.22";
+        hash = "sha512-xXLOo9asAGye+7k3DI4Lb8BkF1LEtOui5u4LTXko6OwIewY9VnLf0DpsXqojFqLxdUALig4ibdv84KrcNX79qQ==";
       })
     ];
   };
 
 in
 rec {
-  release_9_0 = "9.0.21";
+  release_9_0 = "9.0.22";
 
   aspnetcore_9_0 = buildAspNetCore {
-    version = "9.0.21";
+    version = "9.0.22";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-arm.tar.gz";
-        hash = "sha512-vw0eK/iPSDZr05etxvAntZSnwVFbsaz8deWLeaF3GtpLONQD1Z40XDFX+MROKUxLOdDMrlwg/Y+l48A+muQKYA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-arm.tar.gz";
+        hash = "sha512-inUAqBxg2n6ZpJCpEBBTAopdrAyuefRM7Pk4dVtEZBzNLdp2PfE9eh2wvIVEY5V1vITBsL+SXUKvZv2B7KN5Ug==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-arm64.tar.gz";
-        hash = "sha512-uF4vTXcCSmvD77MpAyD3MCzD/HgN0OISG8mN7UKn/Nx+z6I61bgWBUCHuyEQvh/Y4lw8U2NahsX94tikZiX20w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-arm64.tar.gz";
+        hash = "sha512-7OzZcFqpUKrXty+omVli3yw82Q9aHllGDu3eMZkyHpOdiFGl6pFoL8w9AqMFMOS8Oc2SQfQHoB3Ap8Jgaw5Mrg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-x64.tar.gz";
-        hash = "sha512-wv0ETDLLTiC70C7G+LWyJuYhHxFACedbu0hdGStuQuhZzKFl1SSEaNHZ1OwfYK2vu5ofISG2LMQyAZ6CENk5Jg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-x64.tar.gz";
+        hash = "sha512-6vqTsISwnuWHc5u/rdoOSzxzSvpTCAlRAMejEM0mnK7y7HNK4n2rrlYxUOMLkJ5bNR+Re7RPttYI7YpMrrWQwg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-musl-arm.tar.gz";
-        hash = "sha512-vMeZOB8ojRYIzCSOx6rIPkZbhhYt9zzPImyfa2dcVnK1Y/JRSR8+vDGzlKKWbzS7d6APVjy21qowTjJfp0bbxQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-musl-arm.tar.gz";
+        hash = "sha512-gJsuzl7g2u/+XgD40QL+rSsidQJ5k8dwc3dTm/GM8DWMSEpdMojmZuMX3IsunLoh5QAiHP8Tk6gks/Tvp5b+Iw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-musl-arm64.tar.gz";
-        hash = "sha512-rL3bhb0u+XIiIvgf+caq/G4QzAmdX1J7v3JoOJt8sbebmKnqqH1QUOA6cSNxCpW7UW1vhx6kS9n+JmR6cIMizg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-musl-arm64.tar.gz";
+        hash = "sha512-DVeRTcfd+EnGUdoFLnMDNe4LAQxoQNW/kP1drT9DmYF1oBjUXc6hnmBkhOwZOejcmHvla0w9S5ulyk8+VeF/bA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-linux-musl-x64.tar.gz";
-        hash = "sha512-mUkqWET1yZfrTQV2DzCt1zTPLrhYq7SfT/5LMi5nyWO7NAHUQAd/frzM4/WABJdFTz9Q2panvZvappAc0ssiXQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-linux-musl-x64.tar.gz";
+        hash = "sha512-8WibwR7XPmGNO3t/kMPjcSlXQHzjHeCS9tUn/3JDakUgcHuU+YoRZJ9vUh/olneplqKVoCGKrEp4rPr33MssXw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-osx-arm64.tar.gz";
-        hash = "sha512-SnPpnlQRN/BiYZFy3rZPvCIWdERCwbaQFFGS5Yxl9AvoWjInYKuxMENOTGQrkLOYb/xyIkOUDAq5s8H9m18ZTg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-osx-arm64.tar.gz";
+        hash = "sha512-IV9YJwIeWtkwNo9Qz3Z8V1ele2BgBKzW/b07v7R4+thfQsn7kGxXba6xjxASsXUQ14QlT786JCzI1QDpVxeLxg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.21/aspnetcore-runtime-9.0.21-osx-x64.tar.gz";
-        hash = "sha512-/BI1YLgdvy0kmmtpXkOJVqRaKsM7/ZkfLEJE7oSbng6azii+7AOZ0QlL++INnSQQ1zYUVNKzgrmMkdRIAIK3hg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.22/aspnetcore-runtime-9.0.22-osx-x64.tar.gz";
+        hash = "sha512-E+EJLLKlzSSc8ALGcTbz0SItjR3kxCeHcAT/bztYSI70SoKQByQK2A9kLrlGOYXVoDOhO4ob/u0rVZbVoy2jXg==";
       };
     };
   };
 
   runtime_9_0 = buildNetRuntime {
-    version = "9.0.21";
+    version = "9.0.22";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-arm.tar.gz";
-        hash = "sha512-rmY3XTEykH6GMUGXyPn9Blo8H9jjkGhO7/p4fM27mBnfA1RtXTlbFBlbdsAtfpZbEA0hX3d1O1fCvxehXV/ioA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-arm.tar.gz";
+        hash = "sha512-9w8w9XsBeNXjrA6sYkhdrqrTH8jn7QTobTI64isTjaFh9fcPVcbpPnyWT5rbPtGMKuz3wHqveRTyt83HfPhWbA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-arm64.tar.gz";
-        hash = "sha512-7meofO7o1PaD8g/ldv4DiG4c7a2QEcPC5SVpOEnyDjeU2OluciCZhczj9LzsaBb67I8x5iBv/B06YHlo94ZtjA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-arm64.tar.gz";
+        hash = "sha512-U1mAqAqcbvUv5U1pCcn04jw1mvHvkKP1FOI8gBt/g5hrF5sYNCdg4XLQN1qwi4B37zxP83j8c4pSzxmycmt/Qg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-x64.tar.gz";
-        hash = "sha512-b6qEfiWgK4fHN8giLG9fn9XyCUW30jmggKfj2ZuXr0jmthIapV3uLnl8yJ/n65fSNeEkIrGyJ4bL8WlCAVauHg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-x64.tar.gz";
+        hash = "sha512-xvA5IJ5LWCSsV4N/9B6V9qs8ebGhGPSoU5cHqDgd9G07LtmLvYk8yFDGgP6xjGTysjCMgfX2DlCSenayleXEAg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-musl-arm.tar.gz";
-        hash = "sha512-qvPCRMwS6oM6gkffMpB92fvNaD09gFnayCGiCsQWVyoeek47ktfEbdu5tD6xGZtFqh4i/R0ZYgNKfg3W1g8H/Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-musl-arm.tar.gz";
+        hash = "sha512-czMOq/mXltq+UCCYA+iOjsjibdvCPfO81dGVl9+g9qqOubOJ+ETKFsW9+joL2CsSjvNSC7790eTYO6/PlQY75w==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-musl-arm64.tar.gz";
-        hash = "sha512-uJStHwiXiV0tWnwEupqN+F05Ylm8Be7+/bJuqGPYWWIHrnKLlU9XkDQH868Da9covfCvVGuXmpjQ5wTS3U2HTQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-musl-arm64.tar.gz";
+        hash = "sha512-Z3oFoY0FImEeFTaJuetNG/570Yg6MnaflzypR2E9fW1R1zfGpKapvTR+u5/wk9AjwDPjGmrzXbgPC1/0M+l1fQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-linux-musl-x64.tar.gz";
-        hash = "sha512-VKdQvRoKoWnyShjSGrJ/WWnK/5L6DU2h7KvZ8/Jtlax5Dm9O5k1EUVbd3gAgaGoesUwR86Os6VQkYvwNPh518g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-linux-musl-x64.tar.gz";
+        hash = "sha512-KM769Dujtf0MIeMzHAhl6UcIDFwPlBIpO89ULpu6yiePGTcL3vO24idLBScJ6QqvazRH2Pr6NkTM+dlxXRe+QQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-osx-arm64.tar.gz";
-        hash = "sha512-Yde0KF4EKGAUXPvp9WzlCaRgxf5rkYQeUXM2VvXXPNX2fWyTkt8R9T+q60LseAj8e3qR15XH7PKljY+n7iKEpQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-osx-arm64.tar.gz";
+        hash = "sha512-k5U9uU5ZqmyJpRSrsC9/NcvNR1LGE9t99PkPXl/3+DsbqwcdPrmYu0sMVsqoDqZUgsfWLoHwbGaA4WT/iEFr+A==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.21/dotnet-runtime-9.0.21-osx-x64.tar.gz";
-        hash = "sha512-5vKa4y0HejRcH6L4wapbnZGvbuv5fn3r2yPxWJz9AaMWWr46nwhr//+/jQw39fr1pNPwNYNwKZylVCpGgbjALQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.22/dotnet-runtime-9.0.22-osx-x64.tar.gz";
+        hash = "sha512-ApEDEewTFSAmHK3nE5rTb/efGVmoSZCb8sAg4HBLru/6Xk5BE+cZmJk2gHQLvfBcq2NSYNn+AspxLIz3CIKhtg==";
       };
     };
   };
 
   sdk_9_0_3xx = buildNetSdk {
-    version = "9.0.319";
+    version = "9.0.320";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-arm.tar.gz";
-        hash = "sha512-vCi80OeWsupevPDweHt/fDWBICu+vCoBcth8C7UfZrvWGhP9bOwwAVFhPFFgR1i+HVRLIxU6MPT9q7+t6K/pPg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-arm.tar.gz";
+        hash = "sha512-70E5bzkxYczrk6z7CLlCVWg4tiE9YXazJCjD2NAPD9WXvVus3v2vAclCH+GOiwuncaFws6+Bumy2tR4A5QW8vw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-arm64.tar.gz";
-        hash = "sha512-lAsFZRGweMSrFTGPOnphFMV8bGNqsyAn6QEp4/iyBSNqHGr3lOs1qIfXvzIZ/0lSLaLLn5ptXSbjkJCcJVNu0g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-arm64.tar.gz";
+        hash = "sha512-iNeL95hDLpuS/pPL/9rT/zzHs+k7ZAx170aiyqLU0Lbf3KAC/NAH1OlXJfLpdP+9ma5OOp15maV6Znq10A7w6A==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-x64.tar.gz";
-        hash = "sha512-7QgLgd0sylakU8k5RosAYaYKCDqH6vIeA1eUzSihT8APr1LZak5BFvPMHeQOYonNDwio/UeNSeTcTyhXDi9gLA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-x64.tar.gz";
+        hash = "sha512-6zcRALXEBkGoErNoO/2hdy8LaeUjIJEpPHFdSeuDf1IXS5uakzddaSvdv9HVcAXxqap3S0swJ2ZlsMCxqbZkJw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-musl-arm.tar.gz";
-        hash = "sha512-RZyZaYcOlnv/0PwFKWS9QEaLW5vCnsPKkEkLjQcv2GS+IMGGB6+U0anilHMFHYUkQ5Bfw6D07nk6RO0772XeUw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-musl-arm.tar.gz";
+        hash = "sha512-ijggN+sueEqmBbjFXHn5BTnG4xlHk931l6ZIKdzN9DwCvyq+RprcRJ2OmLRIeQQ8dbnSjE3rzFPNLtEZvYGoIQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-musl-arm64.tar.gz";
-        hash = "sha512-+Kq/OXnIr9NokBstIIu9bTzy61BB1y9rumAxuWSoZBmdbIHxdzsH8ne1RS0NSLbqN2pNgJ0VsZj1KA9swgSvIw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-musl-arm64.tar.gz";
+        hash = "sha512-csgexAcDMYKc2fnlrsuK24tQ7TWiogDRRme4hiTwedMbFCx2yrFovhs8KkkEAZkJN6lZdaXPTby5tKL+kZAbEg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-linux-musl-x64.tar.gz";
-        hash = "sha512-iq28J7k3Qr7Pdn0730bBejYJtHiA87kTevNCDK440C1ZeYCZhz0ATHpzoygey1+Q1RYkdYV359966/p7/0My6g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-linux-musl-x64.tar.gz";
+        hash = "sha512-D9b4I5SEsAJgC+pFbPzCtGsC/9Z3ih9cSqLsb7XPhTX78Y2l5PnpupQ5xhzezjbphDjbTm2YpDPXNyWZqGeUZA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-osx-arm64.tar.gz";
-        hash = "sha512-dqMsXsyPA81sgrIlHEjb08T+pxybd785hd6tqVMzuPiQArjrIVUnLKHjtEc1A7yr0z3DvuqpdVBc7B2O9/GDMg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-osx-arm64.tar.gz";
+        hash = "sha512-lxsBcArsGDeT2TO7jdx7RD2queH5UM2VFDxYZzOgq5FMhxlWEGwwvSxs5GzL+76RifzznswIVYDoPwHFmepB4w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.319/dotnet-sdk-9.0.319-osx-x64.tar.gz";
-        hash = "sha512-eDjBiaC/p3FaGnow5uv9OI1qOnYOr9fWzCSnbgoX6oO9CLThx/9pgMpa8BQBME83KYdNe7mXJwxUxE4D6eq8sw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.320/dotnet-sdk-9.0.320-osx-x64.tar.gz";
+        hash = "sha512-WMS1QrZcYfXq6Q2/bhwez4pr00TrwiKOrFk2WWPPUnAffqP+agcCiqZSLSofqKFFfizXSqD+vYGSbfnyBh7cfA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -523,39 +523,39 @@ rec {
   };
 
   sdk_9_0_1xx = buildNetSdk {
-    version = "9.0.122";
+    version = "9.0.123";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-arm.tar.gz";
-        hash = "sha512-7UNHa5macd115slB27+pWK12/h/Pux9wl/Zo1ySSqDn89L1Ct7mn5j4dIX/hh3EShrBOj7mPCOxLHySiFGz3OA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-arm.tar.gz";
+        hash = "sha512-sS4innN0oNN6zEaqkNr67mS7mth3oZIBKaYwG2OsfWaManAcwU0CaO7VouR5UotxQeLwVgDpjoifB9h8yHETLw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-arm64.tar.gz";
-        hash = "sha512-HnY55YxF2qd/Tnw1hynzfSVVxV111RV1m898l9RBNQcA50n/pnnAjxwwOrxMB4YCjmq7I4x7bs2eN8MKnPR1Dg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-arm64.tar.gz";
+        hash = "sha512-ZR3TNJ3EAiIOMqZxvIIXOWqIQrKbNt0JVV7+bV8hjcrOgUxQcmoKhTn4i41Oo7kzZzmzq0BnuISI8khSIBWpbg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-x64.tar.gz";
-        hash = "sha512-ZhrNxI71QeS1kcrsHvl//3gunRXJbUelPzimDHOxFZGrRuurtzEGbmINiXV7kQbyTQj5n358UKPq68tTlGdKcw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-x64.tar.gz";
+        hash = "sha512-jyv3RzPYgk25BZNWJo2/c8dMOHV8EW7KLtBu+P0BAa0EjJn6kh5zdOwbkHh8q9+hKI4APeuL64qWkG78zWHKTw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-musl-arm.tar.gz";
-        hash = "sha512-ZzIRLwBog7ZG3EnKEYIxgW64mA15gWsMbfziUAzNVTchNGgHIqAaTfQuQLGPy+8JJHtb9tZwWfKnOGjSkyNUXw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-musl-arm.tar.gz";
+        hash = "sha512-k8PSn+nKxC2X+NIt5t/rNanoDoVP7a7sNQPsD2bNpK6zqNv8ScESui+r340KhNDp9svIPK99Eyy5uOMv4C42zA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-musl-arm64.tar.gz";
-        hash = "sha512-k8/lsGcKJ6gAwx9oL+3NrNb6DIU5IUQ/X1txoOt0/5u5K1pgag8u1WRqY3UgVrsoIJcy59hVzY2yl+g9hHeIAA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-musl-arm64.tar.gz";
+        hash = "sha512-h3K1/TkSz5VoowpNq2vfr5KbaTbngzXqwV42YSnfHk0c1FgUvw8RHq3GKi9IHyGIq08Mck3SJAmOOeTmyJzMEg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-linux-musl-x64.tar.gz";
-        hash = "sha512-0cJ04wrzTqFJ4S3OFnLIBo19NPiRyYHYiTrIIsJO6O5nOGRIh4LZhifqIdA+Jy3Jr42aX3H3L49fCLcO/n4HMw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-linux-musl-x64.tar.gz";
+        hash = "sha512-zESHkaTd49DBFPIz1sDj0PkkFFzdTEtyvf9PQML656doDsW+wog+YEI24QgJXgtP/V6YWfFMBRvatN65hp63zQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-osx-arm64.tar.gz";
-        hash = "sha512-j62WDOKtJAbQ6cod5MrKDi+k7WTTHIOn13vvJodqNmlYDGLJ/dJ3wtdbHKR9fascNWXp/46zW7kgq7NsYzpYyA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-osx-arm64.tar.gz";
+        hash = "sha512-GQZo7k7OM13BaD483BNLRoQlhm+eeS0nTs+eMxD6H3OpSDij568fMEFb42j7xiTRMXnbe/0oNJNcOXp9gYxwOg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.122/dotnet-sdk-9.0.122-osx-x64.tar.gz";
-        hash = "sha512-riqC2pdrWH2RyLXiAGT5HXvX2y9TDtWyiBh8smsnt6M56c2FHvhfkJyp6PssKq8zAKfH45i+eGkpDJLDSckMDQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.123/dotnet-sdk-9.0.123-osx-x64.tar.gz";
+        hash = "sha512-ceMJszSrro/laHwEv2lyzNbtaV0pleOTJs+60FkBRFoSwKAXEadFqhriQ75m9onQzCk7Me9M69QyppAQNKJ+Kw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
