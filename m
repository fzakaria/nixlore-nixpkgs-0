From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] dotnetCorePackages.sdk_11_0: 11.0.100-rc.2.26504.105 -> 11.0.100-rc.3.26522.148
Date: Wed, 28 Oct 2026 16:14:13 +0000
Message-ID: <580113.patch.cfc537c996c9@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/cfc537c996c94feb928e2322201bebd94b6efb02
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1382e429e97772a14fbf023b0790d4a4276ca74)
---
 .../compilers/dotnet/11.0/release-info.json   |   2 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 3 files changed, 238 insertions(+), 238 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index 7931a31b459f..e6bc71d704ab 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-2/hI2GIq1WbVxdu+v/V2DKPkvjdTYeDalLsqZomRN3U=",
+  "tarballHash": "sha256-KvddlAJtHQWsM+0PmPBV3HdgvlCR7y5eOgB/d2J/pNU=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.1.26425.128.centos.10-x64.tar.gz",
   "artifactsHash": "sha256-QF6sx1wHL0JFukkb34DwvbcS/hUlknkCDgJ6Qi+zP8Q="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index 80b13a368807..a8a12095d882 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-rc.2",
+  "release": "11.0.0-rc.3",
   "channel": "11.0",
-  "tag": "v11.0.100-rc.2.26504.105",
-  "sdkVersion": "11.0.100-rc.2.26504.105",
-  "runtimeVersion": "11.0.0-rc.2.26504.105",
-  "aspNetCoreVersion": "11.0.0-rc.2.26504.105",
+  "tag": "v11.0.100-rc.3.26522.148",
+  "sdkVersion": "11.0.100-rc.3.26522.148",
+  "runtimeVersion": "11.0.0-rc.3.26522.148",
+  "aspNetCoreVersion": "11.0.0-rc.3.26522.148",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "820230c386db5b0106c5430b3e5aee92a7826bf5",
-  "officialBuildId": "20261004.5"
+  "sourceVersion": "5254d8bcf59917edc1e1abc33bdf2442b77b1c70",
+  "officialBuildId": "20261022.48"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index 9161a7a4c08b..030b52e4674f 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-jxEYa7j7K3jdMa0oT9a02/uJxtRkrICF9DtCs812I0nQh0bzL2iYubfMzQnOfk+njeghwVBeyvPWVKxUW+UEYw==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-kHY1S4k2aoUnjJJOvyxSBywlDV0WgHr+CBA2EwqF4hqjd6Ye40NSobIz6OB0auvK5j3ofbDQ9yXT4NgGulw7sA==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-bMGXx36yTcOIcRccd10UKDFiKT+oGbhv7O2x21TOGk+qFZNifDZ8Bf/LcCS3T7+JpA6LyFfhycIP1T097uCTIQ==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-/WjVHYSSnRAgNi6NV7HlT9Sa6xkZOxWPCzowenyFhVSyK3LBGQNFkkjk4usmQm0Pw2mTZT+DHLPukpR8zYy5OA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-h1BaL3BsuIasSJ3C5wpmvkmTeUnQLldvfMai872E9d2IQSjsx78SHWlyiYmEsvtEei0n2EqJn4hjWia3xyFOPw==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-JMfztR7v/l3RjQR27R36/icRx1qLOwYVvp6N4N6BzB7S+BY8OY35Nyx2sywWalTz4lRIUQ6gkI58Nl7BrBBOmQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-GQj3+oSv9KyVTQchR5QvE5+YiTwefivhR7Ug02xba//nyn2MfFP/zY+jGYgzn8RQQTAX1TRwBx8fVW4BMr5QHQ==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-j8tl8qNGsq8/x+ulBVTXOjRF1hvMpCm82gORO6xe7rFn3MYicZuWdWOD/6gm/6wsmWqdO+P2QxWEgXmqgkNvrQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-O7jZ+dUrugPLv4HOHhNIkOvFiXlDfwtSDWq7dDGHMzsOdAuNG64RBQCEvLEaIxfpWDj/nr5imEL/8b9aA4oBQg==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-ZLkg9ghP6xBern0790tFqVoF33aForsm4DZEOssxgOYVqKJEDKk5tL3RA5EftRJARqVx+VgyoysowswyZvnPUQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-C33EHQmEOKqMVN2XjbYvnOP3Es6J1bORvWJizO/qBZvryXrQS0ireuHS8P2rxkqGlLsvzZTLWrtXtIYraNem4Q==";
+      version = "11.0.0-rc.3.26522.148";
+      hash = "sha512-nD0mSN9zKliWuQDKeL+sdOHVd8Y2H9cmknQRxcqFqvjJb0JycVD0xzG1/E1oiUkcqPThrODglG+Y590ouH4C2g==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-XxQwTXiZzBn7X8B3M/lAfl4PC/0gYfp0bdWPYsM3n+sjm3JGCutXNu7v+q6c5v24M3mS8vY6edxHD25w9+3AJA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-GOv0S96+17OhTgnko3RJV/W6PUxbmsK+i/nXYqBka3MzpfKG03g/OaIbCZYVm3SHdFJCH5+VxDyfxMKXxEXMBg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-JzEZRNFdYLktEHRK3ypD2kMavoGQ3bZMHbYr6GOMuX9Gg0GyzA4c/3gfpBIybGdEaJ23TPeeVJnCYCsBGky8Aw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-k1GHIvP+SbCMKjQheo5byLtBbKDYXg3jIXIuNSwmz0JGZ26w+XWPrZXZC/FVC7K9x93hu5qU82a5ZqCswRRfCw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-hTMpYTm3X/Idl8bFlFDKRooegyhzCqNPLkYbn4Tq99s96eUoWtb9i+OzlajfniREfdYFICNRLgmulyjSP/bXFQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-0L9BtGU8BGFONAJ7EG1aZiYr9NICkZvbfRU50hQDn8U/wdv6B4sZd5gu6jZ/wq4Bbln7gGSBMClxkUBW4hFQ9w==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-lQDa/N2n9fET92E6GZTep4l87dfPOk+Ym84E8HJ8uUbjA9o0DB0I7SUVTSy9gfANjkWXRr6M9MeLoKOPCw+OIg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-Rhrw9lnZ4O//ZXPI2C8jHIDrHg5Yd4e5Zww9o/ot9rHIF2qE9Hf/+0bYucIEPAq7kDfv/OWkZo94VzC6tHbT0g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-R+QLUJqwo7idy5D0NAoP9uRfPWtEsELbbKCHLfmjVnoDyD2uOAP3J9X9ygVTGzulvXtxn7Gl2t6vd0pF60NMMQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-IKe2pTQj7SHSPXtrhSekhNwa1h32Zkbpi204Q7kFXQAGEWzhA8+SiCkOXVd6zTv2sOsrhVgEtx5yT7DLrB1f2A==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-LrtFjdn8P2vh37okmzsUR+tL+MTVkNbzacPlm3CWgtZp2t7efnU+gsHJYPec5yenLao8G/mOYid37wM6/xFNMw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-0XwNaAdsgOfAzOmvPjnHoeLpEh2KWbXnPc1cdF4qC35hGJBglWeqmz7vMLM3KXFP+qb+mDaNjYVlPUyHA/kWPg==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-h3Xl0kR88iOyLKNI3Sye3TYNojpIXvCpTHV1pHIqux0ybiL0aTEPgsfXyQ3gM0Kh6da4OtU34VR6yqm26NtUYg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ssb3mxa72ijtjOVg8QvFKv2l5UBcGzPiNZB3Se1hw9t3OKbGE6sdwQKtpLFVhm0Z0BJFEfKehaPuXdQqdAfeSA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-QC+TyPu1XCPDKgathTNXtwCbfx6INxnS/QSrDFx17d0DalxDSLGY6UoMsn3Fvhab/ngqe+wi9zNKzcKI9SiLRQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ygYBRXt0EmJSTmBECe7h/o8+Lb1sB1tSvqyZ3pQoB1e1id9g/YmsvA9hJ/2VDq+hoaXMANDn8wPTLGIif5vthw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-HgIQdVjy725GEujmnfuQXTl+/7Nqyw5HLdtNWRUmNbiSSP8K3qe4QKhB2qyHUlTifeGoNBJQxnCASGIE2c5h1A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-gxuyUGgFGibGUBgdXumqsbQeXAhjntUQIM9H/yvGIQ1TUENLGKj4Y53vkWptVyyl5O0LIgooTcypaBr51fhvjA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-eL7g1hsNcbfi9QAxXLV66DGVdekg1jiNbuh0MC/UrUNxYIPUvAN0e2FstI7SVidQCtaclBrMlCrNQyjjbk1jhg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-aHgFoZ2aFzxJysM+fdxuciMLIz0vDn4pWbJCX9Pz+wGngxJvIoUiW0lVldHHlNOB4Vj9wTO2te+zvOB25KEYJg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-sVWv6e4um0YuMxn5Ow9ipuycsdpYQJlvzqg6FtOMrp44YjOku02WRdPEBuOno/ovhCeb+zpIdx22OATrDfJmnw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-xwgs0SV+QKBDlgEiJeqMmTxlNSQ5KyLELd2MNtGEDl9MawtSb+KFvyZlVy7f6ROCG1B5NUDXz7FZ+LKPLgSnUA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-9GYuRIHvgOLeVzDihNGmTcVFc1BhQJyowM6Oju6AiE38VeJIdzl7GU7ezcTZlVvh2wJTN21jJgEaYjaezSqBng==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-dveQwEJgGBL8SJkBvdQZe5+Rb+xo+uBlCuF0WkHAI3hv2/Zmj2X/ceikVw9yNVSdsS+l7ltP+6GfY7dxLgfHTA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-kSjWH5TR6G9p7bMO6x2R1UAr3f7HfCQNPzpU1ZnVL72BSGPNNx5Y0Mo1UEvpDMZ3cRJ3N4dGorUW9WlTagf27A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-YXk9Ri0JG4pvCi426q8MvF+NTE8CLsLT3pQ9iY50ZLzsWf3dFOwo5wkXqb72NDhyz90zO5R5SMUHfzLNEzm4aw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-yLqI19MBlNRmSyBbSXVJTvLpzIoEj/mm2OlteqxjCjfsQXjiZp/pFm6/Sta+2OAq1xGmfGd0Vw/NN4qiZVlPnQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-I9YqxEgscSjr5sYKphNswT4TxFTk2yG7RnISgNeHgslx26+AgqFYVMZ6Ibqf8j1vAdm3z69M8/YB3MevNVaZfg==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-m128r9VtNe1u9GueWKP1yvdLq1z18rD5fynfvCfxbnIVT6kdrr1eZGE1R5jJduEvZyG5mz9m7/wLgcD5lbx2Kw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-Wdta1pwcF1+xxCVedkklZejw66RzWfM+Hl7aGaQnpr78Lc0K94nmsyBTc+1UzbywvFBbKUF/yjDCDkcUK8SlYA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-gKO+JNzjGPLdIsYkXd6/aLXSwOXa7QVqMnjAGQzzpRrCViX4eOA9AnhauEvpItGKg79nWLBtgVC7Ca0ccKMDnQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-rPzdI1/OLNTBY068wEq3mtP5M5mMnLrz4umD4FKqyI+Qk+vcszwoLeWyGAL71F5MteMidz+ac5CGNcPHFkmFPQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-cSDoyC5rH5db5G55jtVpGSJSV1kwBNNSng89XaqHIBzXl9BpsNTQ/jpeUd8YbG001ZlJP+oM5J3UpBoogm2h6Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-mrrdJRzFud1vKPZBJI+kG/bTDcJCDXSOIw11VB+MVybM0WKdlPAC4/WSw8lbWpnL20nDlPXlzO3SisQiQljUAg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-xA0CXQq6PQEfblPZSm5D99wN7t2aiS/W8VQXCN+zDMtT8RtXFVY1ciHqcXSP7OtIRwAS80hBPABHIaoyRuB47A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-lcwQOd2lh1Rm+zbXLrSsN8K2/ioa7zLLeBWeKJHcI/vCvRZNoKtdyAgB/LdCVLuvoss2LRKqwI/jN4jzUrt+Ag==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-akSxcWoynMnbtF+Q0nIqxkyw/paS3BWqP6nCMJQDQD8QTQTM9JT2vX1rFDEyiv6V/lxkimnLS23tnq6GF+UJ0A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-au23m99OD1b9JlNZrEU/QmyVK72KOEGWPSIoYiVrOpxCZjhP+WRmETR/s+W38/TBmu5svwoc0hdM6s81NOxyZg==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-IrqxSBHQ0VhHD/8jiUpXY2BaX+Ll3GdXG1ta9pM1ioDb0wkiq44Z/+PdzerFw+MSlq5OSyUJ9nQt4Zk8jddXsQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-MkTvbmIglNnO97j/IWF4pDueVWPiuV0uwCh8l1DWcZaZqFiJHJWAn7AT1AZ7GdgDbUiwnpkPtB4qiCjBTptkUg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-+4LHr8JN7ynqi1hQZYMiNbtPOjcn8WoP2SGHifN2YCghxZq0NJw3k0jUxoPVjbWSGplnGmJwYoH9itXfWSoxIA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-IaaAKrGJDjeDpeYXy271j6Y2VHuzadeRhV66UYWF8Sc/+DnedKKikp/Zbs0QUaS2rqFfIUSVoQz8QQXHEWey6g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-XRDzMcAAmXtrRko4FiH5pwYDo8kGPTcbkr3ZbdEEa9N7r14eFSYmJ75WCGq9eb54kkm1ajXSa7K5/HZfJ+ElSw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-/BhAL17QE5izditAizw3LJnLBv+OqlMoGmlmYtGv5QSPcymqngnHWtYqX6sOa/uRMedShdfBV3WECee2SV+oVA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-+DK0ve2M4IRL0GP3lMkWxCDYSNKGrSWb4dglgaNEHWL6UAYuq1/dUQFsRIZfVMSZZIQoCE8PeotZAlA3tZBcAw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-GhZZaiUpHoP7t0rGjhlQzO0QfOZdGVPFm/pIi04pV2XmhWj8r8u0z4ZEABiB+QeI0F95fYqgEJGfG3pg8gJPUg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-OCe0U4g+UnMYeE4QcQvxmj/9e8ongElr0Ds7H19p3EPq4Vlc5yAsp4Flx2Ux0H9eSYeOZgT+uQGOfvavbXnn5A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-hUR8wo9zpFfQf+Z3NQONUvStGrHo31wJqFRwFuLX1EREg3yBzjXYQlEZ6iG8lTAqoEzO4uWQaPoV7fF2na3QZA==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-2hsEUJ4MQt4ufogSq7iLu9gm5SvehdTGlW3oDuYSXj/1hCGXxsqonRBs9kzHq4JNIYTl0eXYwo1N0pjrLehlIg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-cC1gQAK6ZK6sMtIjt42AINLQ3xRf1d6MzDuD9XtCK5eqcPf2GirBglZfB93DWNd96M2kuKrJPYxTcy1MGnhuRA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-SDBvQ2FJkLKqS4G91w6S8bHdaVr2Mo6Ko3jEluGDikIiyjjIBnF+DmvkeOV1m3rOBFWrMVzGctsiDfF00lMFmg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-YSHwW+Jm58mM1K4LkvW+F6bjrFMs7vPuzJy5RA2Y7YmSVQmHqU/t46S5pRxpf1ierlf9PuosUbH9d/9FhuQ8bg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-uTSLzhuvhWslzfmO6uSUNDCDKGLVCfbFJbh7TygL+4T5x6askggK6DFLZCUzdAKqtOL4v4jK/3pEauW1vMIezg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-YGR0HzEe5HHEiCxQ1HcdMTrv2okOrR+ghDSp3NTjrJayKf4QwVL4nZPxGcHbyNiEOcT6VgRxDFwO9T7HuzvxuA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-t7oBd84N6ZoAftuNBrEwRBnDjTPCuufpq+KXsbh0ltoEuYj7bQMx12xr6E9UTTsxM9gISH7fN//0lggr1c4iVQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-+38O+n+hBJvguY36HB1vb5JKPMVSLJCVOnzMsECDQGjjNHbD3nYQ4MdPEPdnMow4xPA1BhFCYIj7cyusuaCUHg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-zFcF6DwKdH+Z1SLTJT+NB19NkWsVawVNhsXTLlRyqoM8uAWcS2IJ3JRlS4w+OHFCcVF7Kq7cgw813yNmfu8jsQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-u0I1eV3Zp6iNd2Yhp1h6ZcrfKqjqWvMX6QjTagnOOiq7nWDd61Oi8buVq1AL9H4fPK++TnI4OzAtOKcoZ7JGDw==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/9Ae+bVRuAZYG7q1sqhYBOocbLzJTvieyh1gDUjTAdNYIsJr+MphEszes1aKsVvkMW4jNO3+vGIjkMpbxuLs0Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-zpnQ46AGuJPn1JhrB12I/IKB+wX3DJ6kTnebnHHcCOcAM2qZMYd4YvqX6LsTCOgVDI0jkFeq1cbyIJPOQ7Hezw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-wqWQYurvaq0htkknYblNKL+xy/nzVzV9UYAIyuFUVf35pK0fcuZcHAkeGVqqDmPSywDxaC6bSoJpp9miwbtbYQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-JAsf6hU75ApUzFSHZweMY42Ww99EdEYnrXjoGLjaPUZvBnffYlmo0I2eytznYY0b1MJNGLRnojBXUlj3BWeQbA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-rWOxzM8IuQmToVJ+8uA7NKyEeNf8rAcgy5auxizgNG++HLkomeJexo/wCBZIgnU9zJZVZy0qVHkE6tmKC1M26Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-aa5l0dbB04tqv5gZG36jL+isSM9xBxUQAPDEK+QQgkiGmI2RqG9pVUrR/otB5qxjm/0tNCvYTHkqLg3rFEFEhQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-FmhP3ArsHYHeEmJ2C2HlDZXsIaWDokZMkeifTL0cPQQc+h2/4SRjQz4/E/9Dnz3k5kYBGU3cKXHVTqjnxr6U1Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-Pd0oycXZofFW2JtfDiHox/c29Eo30wVG8AvkK3CnkALoUeia2nnVpdT2HRkmh5pAT4yGYR/yYRZ1aAhtQMCByw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-I/4Y9EbjVCQ+wT/L5sxCtUjVgFyJwBgrMm/cYMy2uepGXG5ELHCwLVQG0Ro2hCsfFpVbUf/pQDFrUiacP/vwKA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-fS2PEsXyXui20naQgEhEUpKuIxowq6yCHOjRf1pBzTQyxpVFPQZ4lg+jMAATSc9A1MdxYpoHHhn5jdVYvduF+g==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-QwUTSe4cEJ9jJ6nThwmJ++EZh+6tK1q/KLsaiE1t3JiPvBdxc/ak0n0037rjMaNh6ZiikThv7Y7SzScm6urU5w==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-b2LtE44JYQe7BSAR959PHfmTnWZcUIKsLA5TBqafA7/rzDhL7p3r9zwyaE/S38s/E8d1WtRjRbEvWWZJ0XTd1g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-mHwpJ8jV1POU97SGF6h/MSZ17U7/xhWl4aZo+nfOX7lnqUmIUvfD8+FU7WiTg8SAqUYbseNfT94d2OFHNdTfUA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-kDEOu69FI+vSXYqdV2+DA2JQdNZ2slSGNzJdhNTKW0jIRvsf1YEwF/gYnzTz9nsQGyc/OfAjI4rRQeNNrFhbZQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/C7kDewTIZgPdJ/qXRrNgm1t7EhyR0O8yK3ZTVqaCJmhl5uKmklMtmraFSa8E3sEj801IQ7qTNjK2hxEUEIXOg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ZcIM51aTbcx9rBEkXtt+iToDeZKsAoG8UusAvkmXOiHI1QkfIqvtT9IffqVN/7VG4J882COQt8+MQKeLzU2wyw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-3BJRgwgQz3jUK3xwPVh+GNkh9lQFMYSH7iyqfYj/KFRgPoLmHhegmLFPzvCDdkXyoiyxxercLWFHDN68ssTt8w==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-gyH5c3dFibB1DwuuBrLYOYvwyRqos+u/1kOX0X8tCkRfLicju93JA0rb1e/o/VWwmp08hjX17bWBjMbmmQuGmg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-jhBPlv9qbAW26EQh5pp8BmJ3wS+1VhkBdBvnTWqGUYclNSYyUquI7D+J5o+ev/MZFa4NkO75Jr2X/pEyBjQ1iA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ZOcV8kwt0W5yUzAlIuOrhx1lrlYud4ACVDtx4OwqaM5boI7dKMAjzVgdynd/Z+3vV5abFotJIj94OlMsw3MVGA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-wQJnL2FJx3NdT+HyPlq5uiguDk5R5wajV0p3Xmmc1Hic/0UleVfEfxAcb5ywpsrfSb9m37nlnBdaqP9nK4XaHw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ac4xfv7Kf9NGTEP5SH2uBIFNAO1jIOHR8/8ORiZCmTq6UPN9GVuBeBljMIyTiD6Jhcm1jQjKcbPP0WSaIVTzBQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-r+YXyFjVbKgKsLN0oj4IJGLum+Nsctk3clpIDLEGbZm0DCBPDLhfwHWvCOmthyNf4Ac2lkpL+1qoXVEu5cEQNg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-VheCWZGqZf8D6MEpzEd/7aITjnz/xlVoJ42Tk7ZQxMYo5ff004DFwyV0EdXaB6lpYj0wu7ArGZVqaeLOl/O4+Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-Uus0q98tUOcahR2PL2t2A49HmvLZRDlNEm8j/SYMEyeFVksHzmDD4TrZtikh5RbjXwa1FSqzm/dAxnWTlgCKXg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-6iEEdXEIhbdiuNAapKllrsJ1v9axOKJHP1GyAEUSOukxaZ7irdaW5PgGCmHKDSEzQtLzaA/c3o0Kwu9HafiCTQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-3JxkDpnrHRj7ArxdhezoxteW6j4LWAekPbAn9LfcNiRWhFWiy+LZT9DuAg9v6eQQ916u/5dC+lWyj8Bl9DBiMA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-s1JKoqe9iPH3ZmWjo0s5sRNTr9B9cq3OKJ4VrynD5vCaIwq/G2MW+Ls5H13WS1BSglEiOa7gxielAs/f1gHFoQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-YOl5tyuGZgQu6OdP17ZU1OFDpwQgkdULogSXf6ybl5+aAp9eM5WDHaf3ZOl06U2Wr61ry7n/EVkrk3vIK4TngQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-cTeVI2EzjjH84E9aRmx37E6oiER2Cs5TfiA8dMtGIhOiDaHy59qNhLdiPZDqmB4uHfFteb5b1YCEL+/PLDrXuw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-fCzZ2CazY9kvcDhVmh3Q6o/wveQ59shkWPxLmFLxCBz4icx8p+JJY8erFrqRvHkPE1tCmh0gKX273OR3pc0F+g==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-qHmkfgkszvM1KnswykllIu/gZ2XClVyXbEgG9LwvMTNzscF7fsk33G7DVmMmq4zr2aB7ebOIE0QBbYZ9pkOPRA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-VyqeAcX7IRbHQqFOOIxOyNX1MnMeyeQ8CWsFmkQpIrsyZ/Hp8XFxoZhEIDv83ly+u0ZCw39X/Ax709vSn8a6lA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-7vvVqG713zOxhtN+fMkayPUrbh6pueYPfRxziGcVs4GUY1wS367JoKbvfCHHGAiFDurHxUzVdYvo5WamK+S33Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-8zeY0kGUkywon7fYGQjd+D94TX8qGwbeFqmpY+cyv9gfLSZxB6tyuWzEwebXGTosloXRX4Z62rx+tGkssvRZ9Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-t8131Cq/b0pU23MgDeEereVt6DRCG/FAFqKdlfs6Z21luxKAayGi2kqEJC/mp4BivbZaSn0Cc7ddSaMY6mrALA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-fX4yaTMuZ9qrAs9X8MhoKwkndoZuM2Tk/wZmlYaDonbz5qHMStjG22SzQhcEQRB3fuKgN2Tl9/spZGM6JBskuQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-pPkv1Za/JhLl+GAm/SCQAnST2mdsBoVtbjlz+ffU41xrq44LOqfT7xgh2vBUT/+6oEokIF88qVGrUAAiMMrTVQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-jv2uE2waq0k4SaaUfWyAvGBPzu8Ya5gZ07Ou+6V2XrOWUS9eCjc8s77ptkAbFT/2C/Oj9xeiuGkbaoMg9PCmuw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-duhiuEyyyTbFsmINi8kxJs+gPIkl39O0INN61a9wzByd4bDv1UrV+0nFVE/s+P9johVO33sRkYr/1bpYxsfCuw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-A2mytG36vwyQ1bOCYUIvKZLrcDq1QKUvQcJpDZ7l4Vp3lQBF6kIOlY5N+3n0LsdX/XZfGnvk4RWZ8Brn9UJmZw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-ZU3vLwDWu3XxdqRDzfW+mwEz9derWGlUBBVXJS96hqQleOfrtSv7iwU/YQPm+ChMBaAEk8wI3vqsLh0o3KKDIg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-DMeiUvmrqrSs60cMKH4VC1/WvU6tGiyZKQHiXWm2KxInYiDwCh2defePaqRZHwvB8Z1ccglKSn/NlOsXuIulYw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-9WvTu8/kWPU1EB5pkExMBQamgiWadZC6IExalB5xtHAK+NqLokV+r3tf8dhPvx6JtZ77sS/rTqlAOWmW620ucQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-IA3i9Hj2x8gKHX8VjzoQa/+65K5KH/EzcZ9Wi9QI+vBJ6pTwq1fLV6+Cj8g/OB7ZBn1zlZRRqSOOLX6xlk2GyQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-tEZQztHAjZwDisfiny66QP33kn/brI/eGmU29MnpGTD7EgX3b4gNLzpOOl+PkFZGAq7+u0ZgQ+N51iTB6tIwhQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-aJo0Oz7fCT2HcYdkkgtRDWkqlTJtkfYVvbPQ4yeyORHo/T+/YCCXs0LIoPUAzBJQqiU89kzCZJHPO7mLmcYqdQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-KZPHGVTOQErG2zsRvCPgJE0jD0ZlqOL07pTaxWp6UJ0xzu6dp3AktPIE6WWZiPjucQZFINWQqfojHRS1/Q3mYg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-Hyj3r6GnXAhcnaO0G6jpctmtVmhelXrMGuFzH+dGCEqd18nljqma2jUH7114EE5LYRiseKSjTjek6YHoci6k3Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-lji1y0jbcqB2ATsBx80cIQP1cRaEgUG3FGsjnQT7B2XHwUU969A4hxOjBAVGOUplJ05AnvP0cjjXJi4Cj1P4Cg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-KdeE9r1Z5Ycg5/Jlzk01WmFn19bxi2RCVkay/AkwmcJwcQn+SAT+W5AID3MSj47ufe19KMzoPxWeUMyaZWPDcA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-DITNWyCDW+O2Yyju6qCtTGfn8XFvp98ARpoVODhdeQIxBzePrMICZDDYHvxSmJIg173pBtKw3/CIxKyyeRGpDA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-KM7081/iOdLX2Cnmhnb7sE4FGtn6YayFXZaQ/N9CYBl5kkLs7J6nhxFcp9uFPz+cdWRBQAgf8qrT2hYktbrdfw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-c/w426svLaDDIHh8LRKiXjyO5gbI/UQZ4eon1gi23lMLKoWSBxnUa5nBiS7lf5kaUOFsF4u4nwZOp+e4TiCRxw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-lXX3Jk42asq7OI3w2Kmn3bgvHumEdHt+1UCKOunXPnYRlP5iHGkeUHWJSZoFIUCsSrDoxmzFERJZbwQ3Q1U7ag==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-TNGuOrGpbuvOe8p1PMjFLELV295MnvzLt2wYmuiyd+h6pet6MmKns2s00JxZu7nc56iCig6nbTiZnR9VwkPUtQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-95pdkYxud+GfdqzZNZjr80EfUKaR6L50T6e7Y6cLaXAYfBpPgUAwkMa+0vQpPep8PFhCydXsU3E2h6Jf17INAw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-06ZE9HRdYfO2ItnTtrKUGkBNuZjgeEJ6TIKqxZOTEXlztzlOs6DmD6PXnMPza1RS02+hGY2qgBvNKiXuaCX93A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-d+pmJf1qwYIefBy8OagZjqRvlViWGRKXHomd5X4E0QQHAiFogVy3k10/4h9Z7DoNzXQcfQpDk1HqKaHq5r7W/A==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-bhAhE0nVjdTZVmacJ7JKuVnN86L83zEztcWeIrLlaehHyzQAlG4g2tpUisnoykXRWKAO4HhCRqI6TBVn8lZluA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-PTIrQTTQ/EeFEbIUt5U53PunlN9tmKIuqbEuc/sw1q26bLOvVQwDH72q+/P5LGLXhSw1g2PCvoOf4cpqBOwgEw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-qQTjzb/ZyzlRySjDBEoLmrTS0elPLns6OPTgFdkTWAyhrHVOnKhUaL88NkTg5agX7Yc5ODMent/YsTHnaBmMWw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-IxiChLmDUzN4peLCSzyUUGKOW2CEJU7uhEC09dWtcWOPPFc0JQ+WNVzI81ofObn0TV9FLQiNsN3oz6AKG7EX/g==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-wWAndt6bxPny6JrsyKgl12f7Yzd5hf35JAaOSNeMLTE3vtbmIYuWW0gg7CAdH1P/uBNr78AD6pwAEsRcwTNOtg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-lQQeg6JC0jp6mAXd/RCRTrR0hsZ6DII0Zuwe/INfPoBvfNQpub30eNxEBGP8WaqXZUxAqx2KR7l3kR5stMEWcQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-tyho9IFTNgbPDijipz5ZyrNj+ArsCIbVqNqawcRSFLlbDSFLyHvufjgtifgG5QQvatnvJ7IwVFLTZj8MXRC4Kg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-q0Six7eJWkCBH8+bn1ZJtqlFLw+ACUxbZbz0uFjsG4Du58HOp7dxq3CAnJTiRiz2yD9l8m5ttHWbhDx2megv5Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-uUzbWe5VtrjTbx/0imz18MAYVWdjB7It54ABw6FZATtOSQhsrZw/yFoII+CEtVFbDXYE8d5vCYczTNMQrhUUXw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/uJXwGUiAZ7ZsvcjBfx9tTRZFHBVlUfnpiyGqGeyHDVIwyQkfajyBM8a4WkTnll7tku/96ZfOXQsLZOqRH64iw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-qLjmAu12k8JkVDhgXH304GYvbgXRGFb8HlLDL8FE+khiMXxnmlN+Ri3fBdlmD64NNoY6q/BtAikRQlJM9UDYDw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-mzd/NwhuUsTjuHkyiE7/ny52owY1DIcOnZCrFgjJipssz5VFOvdMRAAvl5ll/FKr9nHFiamrG5C4DywYY32y2w==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-3JVwYpcAIbcUr7nfH51QMiWKKvgq5jhngac7NJmLzY4agJaQcJy7QxT0yEaQxJNbn1D4Fjy1tS46FMDfO5hryA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-7IZhKQYTQgIf62BpGE8+LmWnecMZRpoGFSmKkQcvRf6o9kDPpn6RahdkbWGe9DQC6DJxAnHjDMiPd2RVyB7OKw==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-7qtt2uhEEMNl78raGZLhQqGzNIoQKaL4M6URoH6w7UcP1NPj0CH/FhDEBzmIquUZ5tHejliuJS3cjK25ZgwAiw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/+KC1rM7CnATrlz/4y7czPObhd5Aj0B5Va0K7nR9xkybXafKxVtxJtOsJt4CT4geivb91LHFjuKKphTNu2p2Sg==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-Gke2/vSd6pznUB72HsUUnU2FDoz2qFQu2QdAPP25s5OMG64bW95IwND9E5ajQJkKFIVE39bhLd6hpvpwsQRrtA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-SqVHbBd2Sm5jHFf1Eon+1fcgOp2BCZ3o9dGniDThoAUN8GEhfZb3aEatPIPiYW2xOthfYov62cNJx6zGQ04f4Q==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-MhguJhaxwiSBmZJ1IlPnlKSmaTAOZYtWdpJ0uh8+K8csIr62UWVySjt3HZ0IX6h0dCJgHqpxdQcrdivDgNt3SA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-Qd/66/10oStFGXrBlcie6aW9D7q7ek1hnuMdgYxCgX+h9EZRdU+BT/zAf8clcvUii6DMg4GWJ80DEz0/oMmqAQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-qBlrCY+7+NcHa2IYCBMFxJxp58wWIjD0m3i74va0OaH2O6/AhAa9dETX4gtUMhpF4IEsiko4rZNQwLfDocYzKg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-h44SIpKTuwjhZ8FZNkIbSE/vxk92YSehu/MUui0x5lxOGDe2oKXdNY/GLZtR6Vt6xdft+i2VDlwEdRNJnMYCMQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-97UhKB1JcpPs5OgVo55QZ8qNXhMfMRGfTcCLPBrN4vyIHOSVPRv/EYTeE6XgvDoiDVF/qdJai32QVVboCfGL/g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-dM0Fen9oFpD3GxYBsJ8ZRw/sB1x0lwHqGsqtFsYDtpmlXvLDTlZqhSV4mzf4iBKas0ziD1K2MqThzTpiXsGWhQ==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-nIioWValWLBdCRGyrwLeuZETLcU6epMVu+Qetwu67lJCcNqI+OkpRmlBIw1gtY/1ZZHFRNztrpXVnNRgBnWzaQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-WvrTcf1PKt2rPDvRl6CVij7bfe2d5Vsm2oQH5e3RGjc4BtQAhVCEzY3FxiEjMKLMNv3J0sGdX86/vML+ZdVmNA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-KCau1sxmsgIi8NUp9Jf2TFnw3fE06WkmDsz5Lhj+TpAD9FbNSIrZvCzmUPpAXbzG6oba19f/H8S8yZKBJOYanA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-EoV1UcqcM59Jw7ibru/P1Yw74UjVNg4KtW0uGaHmgF7t/kHRqJjnQvaQyu1scekxIWu4W2P6HUlPjvGYUiOhJA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-B9iYc4iAaaj7gX+jdBUyf+4S/d/KgXtzwMwafQshGQEFfOb/dmTuORyRNeWfEZ0gXLFb6xKGIvjNpqJddlxztw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-ANKAaaWsA/Nsg3DudjiWorvEGufHn6F3r8glAQ4H2IArcR6zEgYTexaAKN/o409XOHqum7iWMzy4xR9kdtXCcA==";
+        version = "11.0.0-rc.3.26522.148";
+        hash = "sha512-T5LJsd/cLVJjXw0Y0Tc9lByuFZ4A7IhGhpys3PECZpCSMJ6xofIbYlAZrARLhcB85BIEb1IcGYYd04f/gxAtLg==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-rc.2";
+  release_11_0 = "11.0.0-rc.3";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-rc.2.26504.105";
+    version = "11.0.0-rc.3.26522.148";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm.tar.gz";
-        hash = "sha512-wnYJxAVqoNtOAT8qk3TpW3S2dSD95ciqnIrBjUcquahTYoWEKa8XTi+U3tUxHLMFIRJkqSJkNEjBEM3/BI+xAA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-arm.tar.gz";
+        hash = "sha512-KU1mvIaSviz0eFYzek6B99pYPjNA9IfqBpulV/XBqxf3NcoTMQcunOXnnva2QlqPUHRti5q6cYu0gEVQDiiUKw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-dumAYGoW7cogTNvmgmIgWx5BNI/onZZOqGKj29gtWrAXvbqWvoYlzJG+cfUCvahQ5A29Rv3Y+ND6G/a6GJkRFA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-arm64.tar.gz";
+        hash = "sha512-4xZVNlEeaV43FoxlCtAqFWQ5LDAA8BkWiqp8gIE9weFgSxX9fIo9Dpm0i6tNVKjWGB465L2yqJ2dlUirvbvR+w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-IabiG/64wE0yhKOooRhP9I/k8flcn7MgNrbmErRSnx1d+ndlBlck5dm/BZl531q405M4PPZFe3O80afpG9oqwQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-x64.tar.gz";
+        hash = "sha512-TJMZ3K2N1bXq5zTa42MxADp4TkJAE5XPXiSxk5SplVSUodexf/TpMh2TzR2WDKjGbPmoSekNHbfDWlC6VPgmDw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-arm.tar.gz";
-        hash = "sha512-1ZQOJvo8zQKDqDKCEs41hzCfwEm4ImJNRCdk8tROGmhY2OvfL2M4PYVvStEaccvrHjO7l37Ee1HBuHLfkOb2Yg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-arm.tar.gz";
+        hash = "sha512-C4pa2wm/ah4f+A5y1CPEeA5R5zLZZeSde0b6kGhWxtyvpN9fHGlQPL+bzSA0AsfnJAfap8dbGt1A6Ah4s4UTGQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-arm64.tar.gz";
-        hash = "sha512-QMH9/4vIj9Sd+YFkfv+/s7Zuc3WzUP7QKjIRK+2VoO+0Hf+pMq07QdAI/ocGsDxLnsI85UaRhyNLPVHPi5Yy8Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-arm64.tar.gz";
+        hash = "sha512-GInLGUtUw+ILSz2j5a2fZK2qg5vB7jhJTELvplsdz536O08NAc0G3Daqu5pr6YLjFW7uodn3But986YrUY3TxA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-x64.tar.gz";
-        hash = "sha512-mKSSJGQKAW09ja9K42Uc43MWBDfS0sfgheTRo6ugbQikUir7NT7BQjJ5OzDF9gsxOv1OYV+IBdgQwxUXKFl4DQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-linux-musl-x64.tar.gz";
+        hash = "sha512-hSD2e85NFFDvYDqQwltzPvpAOT5sGQSMy4LWaa6LalidC3Mjkaw79BlV5L1zTXnXUdc4tCCqVBbug/WXiz3uxg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-5S6huMkQOxP+uiX6AWb+H9p5a7c5D3ZLidqaJLobqToam1XpXf6IwDjIP08T/37E4Pyrv3tTbi5JKNMEpyKJfg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-osx-arm64.tar.gz";
+        hash = "sha512-qwIZyZWXC1N7D3nREsA6kAxruozh8lYWs4m+dkh83I47EAZbWv9YbWtOuP/hfEnBOtLBDz4atsWLlF8R4sYQEQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-cHdPFVSLALT9TWfZwF2HClHYVkfBz61KtEELbZ89MdRV2py6QSu38Y38cb18onRHxDYRZV3bIeShPUONhEXK6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-osx-x64.tar.gz";
+        hash = "sha512-kdCv55xDVeJ2NBoQ+/2L/mlTWFw8oMLV3AcGGFjWO4MRvNCbLeOfHdsAMMi7nRcEQq6gEJIA9XTkMRSAngmMQw==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-arm64.tar.gz";
-        hash = "sha512-SACVtpmlD2GVq3cJNegUt5mWHn6M+HjX6tKGv8IISI8I0opS45ejYlTiXQwEGEhZ+FGZ3SNJdVymzIk1XmQpPg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-arm64.tar.gz";
+        hash = "sha512-py4nmoz769QHoFPG01gPeSuHLpN6adzbc6iyEyKQ6jla7PqjiXwYbr0fdULgo5J+DLB9ya9fVgrlLlCM0lOBmw==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-x64.tar.gz";
-        hash = "sha512-QMrQTmc8Cff6HLKylql3/phW0EpHjw7O8MjoxqKnsv97RdtYE1bRGGoUeFSDYR0J6QZmzrq3UKHJewSEnKo6iw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-x64.tar.gz";
+        hash = "sha512-YNSGtSEyNTPycenaooVlRS/Fi/tFGVvZmgbYTIi3Mgj49fUh1aeve/qYaFT5UtxkvrwqnHYDo3z/WM7P86oOfw==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-x86.tar.gz";
-        hash = "sha512-bV7M0ED2Uilb62VMIrUjUM7qhHfInJd4+u5WUtkLLmxVsh1WkcJcix39RioysWSrhaYNeM4HQ6Tpn/QJl1S8TQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.3.26522.148/aspnetcore-runtime-11.0.0-rc.3.26522.148-win-x86.tar.gz";
+        hash = "sha512-We8O1qdf6b9oPQgRugg3DXg5Uh70Wm/g0jHZfCG/M3bmrJ6NL/kJb28BoEuRRmAjLR+thKBJe6XxdWeeGFs+uA==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-rc.2.26504.105";
+    version = "11.0.0-rc.3.26522.148";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm.tar.gz";
-        hash = "sha512-90wVMyo68I1CQomG0atgUPc/AanQmuJB11dc8RwoK7crz+ZX+cjfWo1v7yrHLD0EWUrIZGOZLqQbLUB51PS7hg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-arm.tar.gz";
+        hash = "sha512-Gq1g7iJypfZOjrNENbhF3hmek2jgxczP5cTs1B2puQSfAC6ci/vrLC3Rz00luCRgTAlg/q8/iSi75T35dyIDLw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-5xy/yQLxZZjZ4cV/XUI5qAPdri0IZ/D59dped1kDiLG7JBTVhuzmUC6Lf9G75iVwwJAXOUjnGj9nfNlwpX+hQw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-arm64.tar.gz";
+        hash = "sha512-+3A2vkgI4kA5ZKrp9G7tVksJwX8CA2sR4ArHtRAj506Zv45UzDuCTfvFznN6EMRDLN8jODcBENMa6hyYlT1AXA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-WduIE0/dkBL8bEP0AYGJ0z8/88yHFyL4piBddfEU8tn1vHFgU2GIjKD3SRGs4G+X+bQZ7rMW1SC+DCQQMSM5IA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-x64.tar.gz";
+        hash = "sha512-OwWSg/aJ1DOKLe4z4bQz8iGPnXVOJbloIf9oKB6l0PNU1PKEu6ANi1lM8sFmUxWTtTjj+DCKNJym6ETudMA+uw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-arm.tar.gz";
-        hash = "sha512-a2E++zGmSXAI57HCjeFkg4eHWTJRyW5/mYB1qluyHGf9bySZf2550LKZx2VjsxajUTNpN/gLBx1EBroHNNbI1Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-arm.tar.gz";
+        hash = "sha512-Buzad8NgmWbc/xyirBYLT1IEt69+NU5r+R4VeVHLGZmCj07bZZmuSfrYE98qF1eaKptIod9JKadNNiTSmVR4QQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-arm64.tar.gz";
-        hash = "sha512-nj3g1xRP9bzct79lHMt4HcpuwIp4aLTZQZZ8unTmbEyyes+pnqMzJaC5YaVSf7m5bOTyw1AeJ6JyubfqCUBPPA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-arm64.tar.gz";
+        hash = "sha512-t+aV40gmBwcCSsHsic5EvkrlAePh5f161z7IjmvmKyerrz8+MVpCXWRGVxvhinVhH6qsLDrQdIvj8CUtaqKm/w==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-x64.tar.gz";
-        hash = "sha512-E01wbUVCQ9z+A6li8r6raNWPPq8W5ft/tIXE+RJZaC5crFhaNe9DiuFnWPLCbZgJGDYO8pcHC9RRtfbjAzAUJg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-linux-musl-x64.tar.gz";
+        hash = "sha512-F8UcljPSg2B8moI/I3lSiUQ596Yovl2Rt127oEAOOswPxBMdRoHL+1MnRIyPGg1ziIX591y3vcFd47bnWLuprQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-5Qd6lrPk4NlBn1il1ju5bodKFDpzEPbjLP/wNMJHF4uMMjbqpZSY/+3SLz/R4wPRgoCvpj9VGLMOwNhz+0F0uQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-osx-arm64.tar.gz";
+        hash = "sha512-nWa1WBCQe2b2YHQiMo8k58ipBDZoiT8m+96oTE/UkcCsdWXAWI2lm4CS5abzXNA1Fv65VfIQ504uY4X5fLsacQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-IE3iFZufRFwQwwFQrgompmfvihyyvMl8UvCo+ZDi7fJ9SCngCOFD6xlD1Afthbq7oT3b/FEZqik+O9zpC+hKfg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-osx-x64.tar.gz";
+        hash = "sha512-NmBm14o04SFJfh6nlEy+aepu8NeOurvkSuXt8QJTK/yTU0NJtKjJK0vBX/Mo9MUxphI5E+7Xd9pbORyT7caIqg==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-arm64.tar.gz";
-        hash = "sha512-rTz8SWHZaGvs0e8fLM+4fBGTr16mRTWULZPh7RQUuvYcanG1kIlTxjU8EXg4wcuEGBN5zT6OyZpAH1PuDzGj3A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-arm64.tar.gz";
+        hash = "sha512-p3AX5q1z2WLcFSCDmIQbyxpbVS+jx+PNikyQnAWVRtNt1RkGyboNs0jREwjHV+ZyArNigvlzumQ5WAa6sLnRUQ==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-x64.tar.gz";
-        hash = "sha512-VR599badEb1NM+Qw+F9o6EUId7rZoDuEWjYomxOSSKaCwioyz6D2gRh2xxL2ds92Gh2a1uiXJ9a56JKbJxlA0A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-x64.tar.gz";
+        hash = "sha512-u2j9C07UoiZZaTua/rvz79nCzjVfj6x2ThmE6wZ+O0LmHSdQkBBa9w+9L1Gkr7w0029NPCbMdk21qBu+9SGmsA==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-x86.tar.gz";
-        hash = "sha512-79kP+j0TpGSOF9ffSIRQRzcNANhVanrK6SVeIZQ9gW1FAK57sKQD6h/3Ir501FqiSrmmoKBGE+uu1zAg9vLNAg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.3.26522.148/dotnet-runtime-11.0.0-rc.3.26522.148-win-x86.tar.gz";
+        hash = "sha512-aR37LBrvkcfxTVbtD9dR3DzX1ZWug8ccc0CBeswtMDSckGCp1sV8HVTNRhZ2yXSNq8FQ3A0B+2t8rrrBGyn/8g==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-rc.2.26504.105";
+    version = "11.0.100-rc.3.26522.148";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm.tar.gz";
-        hash = "sha512-/G6rpb1sJwSWvWEaalyl6/6xev21T3bjDzixDaG2Xoh+8RIX/J1PUWuBXbNryIHt212dhovcxknBx6zcSyuddw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-arm.tar.gz";
+        hash = "sha512-gE0bM8TZQV7BtQB37+ftuhkR6JZ3ldNE1D92AvXNPkQAuoyxAsY70tmCetJ2BWSdrDvMAV5gVSbYu+/FW61zeg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-LrrqJjuUKK8g+X/YtTeeEkjyFAHoNFtSkDh/9d7tqEZkOU2i+exIBFMFbDB+2KToa/Z1IZ6QSm4dBrFWUlqpWA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-arm64.tar.gz";
+        hash = "sha512-6HiMuhh3kqZL3FST2kwpBmBw85lrDXiZ1PSs4vdvfxASF+iINFIjlKoA4wbxyVBvr3T1zSN5++4xSwCsjzS7Ww==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-VOlGMzkzfO9o9FXpfa2sCp4bSUFqOxVQS1dxRLJK5LTu1Oe6O6xQdlC2Ht9wTpd7RifTgE9MJojMW9abTy7s3Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-x64.tar.gz";
+        hash = "sha512-d+9gNiLwYyzln8YxhxydDsDHQCOZg3xlnq1bb8fqiY9/ZKJjLs3I0zMOYIMHQWo2v/kKTRAXkhBIlnYWe5uA2g==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-arm.tar.gz";
-        hash = "sha512-fKgF58jBqDwMDu0pqQVh9REv2lG08SJPUB6hF/HVJy8/jih0dgj+j5MS4bOtMS1xWVQxTcZR4ILfOnlLqtYSMg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-arm.tar.gz";
+        hash = "sha512-l5ZqDqOYcjTo97c8me4x2gzba8CF1OPbfW4ibzctRi/Fgl0ijrfRlhV7CNv7q8xWhZ/0R8bec3TGmFVfc/j37w==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-arm64.tar.gz";
-        hash = "sha512-UFSAb0lsMzhiGiopyfOwYdkwq5vK27DJMzRYgJJxG2rTah/CMJweiOvwHDmPgBTsDaLt+BWNO3d2ZW9gtfrcSw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-arm64.tar.gz";
+        hash = "sha512-9N9TMuBZQeyhZ608DLeV+i8TNf9tRvO3V7VhZIHnDPqwigtxiQLu9yMrCC9wpUxoRuGgi3FnMw/dms23Z2FXNQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-x64.tar.gz";
-        hash = "sha512-o6lW5E9fm3vg1UeqvK6rSSgxoGqu5c+xWVIIShI/6pVgNkkB/ZRby062XqYlE2hlLnYzZSC7mIrp2k/+DkpRjA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-linux-musl-x64.tar.gz";
+        hash = "sha512-nb5VcQGr1FoUE5bHApOYRRwzQU7diZQQw4hIxArCaLYT7vlzsBAq+Cw3bse59dicY7Acm8FavFnMOVmA+wxQwg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-bnRzWfLXJGKmLwItwtbzc8zfhLO9wR8RCxeXuEatE9M85yvoo+GeUN2z+j7vyMlOZdY8CwPuGH+i3BgynRp92w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-osx-arm64.tar.gz";
+        hash = "sha512-sG4QNAKSh2Lzd+VPiCSbdW/QkSGys9gNlGUoFe9J1fLkeSL+/AVV+VStmxo3uohoCJbga8dGtXkQvlo0LBsnTg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-VVKxeHM8BqReKT7iYaMlbc04xaUwKR1Pn3Lj7Kv+DEhMyvKzvA9sexeAQj0z4TTgSLhm4iPbcaetTwx7KpV2EA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-osx-x64.tar.gz";
+        hash = "sha512-Z12otEn0c+VNwNEEZTaCoG/33S82iqbM+40fv2DChKGsM1Fx5y+exrTZR2zWWoUXnJYFfqwwDRBwtIAsufG3CQ==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-arm64.tar.gz";
-        hash = "sha512-37/M12KZu9QmDoPSoF+JRifPxEg597LRHBYON5MMgy2IlmfAxW/PxBDINgG+Jx7p2baOva3JkXmK2hknWb7iog==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-arm64.tar.gz";
+        hash = "sha512-6yp77jsQ4zuC4GvM63vAePgyaAYQQs2fIJDy8F4DqAoaD6nJyFCNv/oxl5PMJoOFric1h8+23LQZ4sXR9gRUIg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-x64.tar.gz";
-        hash = "sha512-gJlvuCHe2Y7AQ56ozsnfjZocj8OMpJqCjKUKz8NCrIzS9BLxFqZk9fKF+gYRi0YjW8NM4DS+MRKlajuuBAbOBg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-x64.tar.gz";
+        hash = "sha512-Z/h12913Bt+K9kdeaQtQy+wPIXu04jitHj2rQ5YZUdqw0V2AVIEKacQFMp0VbRmJlhWc74amYJyBc/jsIMnsoQ==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-x86.tar.gz";
-        hash = "sha512-A4pYC++f4Xfkr+uTOUxBySQ764EHnE5ivuEWSjCRagX4tefPViYKIc05lGGVFntfDYpJLJ7T1yw34Ohei5ZNQw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.3.26522.148/dotnet-sdk-11.0.100-rc.3.26522.148-win-x86.tar.gz";
+        hash = "sha512-uessjkj1HiGNmszP/+w1rAEk6gPKrtiDgrdT/3CjMtbdgr8vDjzn3Jnxk9unt5i16YjGLw00YaGmkYE8vj13jw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
