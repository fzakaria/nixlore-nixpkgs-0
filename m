From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.24.2793 -> 0.24.2864
Date: Fri, 16 Oct 2026 11:29:36 +0000
Message-ID: <574808.patch.8311c0c601e0@nixpkgs.nixlore.dev>
In-Reply-To: <574808@nixpkgs.nixlore.dev>
References: <574808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574808/commits/8311c0c601e03d9aad7623c4622704ab574eaa78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackett/deps.json   | 100 ++++++++++++++--------------
 pkgs/by-name/ja/jackett/package.nix |   4 +-
 2 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index 5a4ef49c0a21..39cb8a0ace53 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.8.1",
-    "hash": "sha256-77LU4Kgtw2seb1IeY6sbc8MiLjU/oQKtxsP2OmeeLZM="
+    "version": "1.8.4",
+    "hash": "sha256-nC5xsx2V7/T/fZXuYc4J86jm5k5Rdhao3aohaBmv/2E="
   },
   {
     "pname": "AngleSharp.Xml",
@@ -61,18 +61,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "9.0.20",
-    "hash": "sha256-iIl7wSYVWKi8rvA7DNue1uRModxXcB3IuPDnRV1FdVo="
+    "version": "9.0.21",
+    "hash": "sha256-ZvGiD3SbrGnp1wdLHgi7mpGi9lh1p4+1AoYwXUMWpNs="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "9.0.20",
-    "hash": "sha256-OBzVXrcdQPJNpePiDnfN9hzBrVVqX+r1bYZ55DHW8x0="
+    "version": "9.0.21",
+    "hash": "sha256-9CzB9GsQhSzh7As/VSeXT5ZAONrpCKQlFb1IibidQow="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-TfT9ugJ5CS3waqZX0Lf509GXVTI/H5u0Uua6i/lr7/E="
+    "version": "9.0.21",
+    "hash": "sha256-pW1eG1LJu50CVRDBGpGCMjpqfScwOSoqx9ikx8bQGwA="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
@@ -91,13 +91,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "9.0.20",
-    "hash": "sha256-N0DEFIpeeOSF1vh5JOxgAJYj5eFYwRTMeveAGVOlcI4="
+    "version": "9.0.21",
+    "hash": "sha256-z521uJjCbdhSX9vL3rf2epY9FdA5IZJ5hrXAOhnmnNo="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "9.0.20",
-    "hash": "sha256-0qYAdcqkSWEhS8RRzW4gH1vT8DrXGVJsrCL+8CfVh1w="
+    "version": "9.0.21",
+    "hash": "sha256-qwi5Y00cwsbDcH9zjZQN05MfHIGgbnnfRUwH9G+LGtU="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
@@ -126,8 +126,8 @@
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "9.0.20",
-    "hash": "sha256-hKpZvzllStoABMCtJb5sX6aS+xb4AqMtbQRBZVCyReE="
+    "version": "9.0.21",
+    "hash": "sha256-e/adWJG6XZQobbKZe9btSnRzZm5l2PJ+SeDigQMxCt0="
   },
   {
     "pname": "Microsoft.Bcl.TimeProvider",
@@ -146,8 +146,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "9.0.20",
-    "hash": "sha256-Ie6LHGt33P0BWd7R9uZttTKdR2rC4jrFSSORtZMgn4I="
+    "version": "9.0.21",
+    "hash": "sha256-H6sNyMK9w17jvLBpr8mbEzg6uTRKw+UKIk9fBYO8ZQo="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -156,8 +156,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-55kxS9PTEzX1W77MDbrTlx2/BIImwd//oY24oh4llJg="
+    "version": "9.0.21",
+    "hash": "sha256-Rmb4W+K/QkZhgRzTDD0gbNts+VHwBKbsousGlBnLVd4="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -171,23 +171,23 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-PkIyJiGugaYdNz2phYFOdohqVVN+AiUmJXoUW+c8sRk="
+    "version": "9.0.21",
+    "hash": "sha256-SnnU+jexhU0O9HIt8pTG1pBlHwgppBSCHt/ts2nSkrM="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-IH+7yYBlBmdjvvm+8N0L2t54BefO6z5ZPoU7l2dsvU8="
+    "version": "9.0.21",
+    "hash": "sha256-Cm4frjA1Uth2FBGFoxjlcctLa+CM6hb0g2RYp8nGyNU="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-XjUJOhM+L0I5oP872+MwjDq/23GRB1QrBDMTdcxZ4GQ="
+    "version": "9.0.21",
+    "hash": "sha256-7JUFS7vN5bgHRvolRHBlzwPH1aBCuHV2x7043E2wwsk="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-RlbC8WUtfeU1beJueI8EcElHkMmuSVVo0Re2fp9EYa8="
+    "version": "9.0.21",
+    "hash": "sha256-UgI9XGgY5kcbbq5WASn439SZB6i4TblhT54/ELxTZhs="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -201,8 +201,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.20",
-    "hash": "sha256-3sE4HSIGIGzStqNyJvALfmE6jcb44cZ6Z+MOOVi/lO8="
+    "version": "9.0.21",
+    "hash": "sha256-9AQ0KDxipp0eC04kaWCCMcWtZwnkCwy3ViuED5fvVMw="
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
@@ -221,8 +221,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.20",
-    "hash": "sha256-hTwxuDdtzif5tCU/99RzYwvw3UirTaluO1LPSKX6xVM="
+    "version": "9.0.21",
+    "hash": "sha256-YR7lUBx09N6EwxpkwBNjnWhd50OpYFwRxnjFE+3i8I8="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -231,8 +231,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.20",
-    "hash": "sha256-GFjEzz6ravQ2BZdWIHZgCfVl3C+/nBVRFaI8D1sP4jQ="
+    "version": "9.0.21",
+    "hash": "sha256-hUj3w0GL+Ci1IKWShOcAFWCniYc8ki/UOXj5tzyZdZ0="
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
@@ -461,8 +461,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "9.0.20",
-    "hash": "sha256-62i3HS/znDdNyuXGP2BL4/kTeyvIKdU/C1cQlaeJRRg="
+    "version": "9.0.21",
+    "hash": "sha256-d9dSLPL5kgQ+xHSxjwNEFSc6lyXFqcIYYi6ql4P8qQs="
   },
   {
     "pname": "System.Drawing.Common",
@@ -486,8 +486,8 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "9.0.20",
-    "hash": "sha256-/2APo7XOf5SADlbI1tq6L+v7PmDRbVZ1Wu0OUZBl3wU="
+    "version": "9.0.21",
+    "hash": "sha256-grxZx12BSWBoyk6P/qeWdOlfjdQ+I4AjbZzBqQoAccw="
   },
   {
     "pname": "System.Memory",
@@ -541,8 +541,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "9.0.20",
-    "hash": "sha256-pO091N5dCajT5McRP5Tg0j+MLdcidHzaW/BxlNAXvSE="
+    "version": "9.0.21",
+    "hash": "sha256-qKRzgI7ntKKetMkXAi2UbWd6mv7NVl0XbrcZ/+KGq5s="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -551,13 +551,13 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "9.0.20",
-    "hash": "sha256-UdaQyLCL7aeqiSDCimQO9TAcAKvaL9+byDLSuWR/rD0="
+    "version": "9.0.21",
+    "hash": "sha256-v5cuHDO1sO1TvP9CwV5td3O+eUwJHct89QyrfLeb0KU="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "9.0.20",
-    "hash": "sha256-4pFYoAMS7CYnKweD/7LlmnFmFflVcKk9V7hHh/IAllM="
+    "version": "9.0.21",
+    "hash": "sha256-ZObzcHkBS1dydqrPYqRmD+BTtdqkQmnPiGoURpd7EvU="
   },
   {
     "pname": "System.Security.Permissions",
@@ -571,13 +571,13 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "9.0.20",
-    "hash": "sha256-ESJi72H/5JW8QC6yL/1Z0Nf0C0xCjfFXOokS04fNtAQ="
+    "version": "9.0.21",
+    "hash": "sha256-phBzGBYAx+PHPljBC8smyqb1P1H7YL84zh6THfA94gE="
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "9.0.20",
-    "hash": "sha256-fz5IgKNlq4tpOAqgCeR01lkxL6ukoC8XZcgIoLM/N7A="
+    "version": "9.0.21",
+    "hash": "sha256-M64Voi4q6lCUfbNcG2cGWEI4X4Pg8aWmdrVDs8ztoSA="
   },
   {
     "pname": "System.Text.Encodings.Web",
@@ -586,13 +586,13 @@
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "9.0.20",
-    "hash": "sha256-K7SLnVL1MjkBJD2SeDRjZGtTEuRtssq23MzaQzoN388="
+    "version": "9.0.21",
+    "hash": "sha256-qL2QabzfpJw5aOeQQJJSbh5lML5VdNxrU+mYuSStSfE="
   },
   {
     "pname": "System.Text.Json",
-    "version": "9.0.20",
-    "hash": "sha256-g+t+DTqDC7J2sebjBCVwlky31r3rYqO4NWF247zYRj0="
+    "version": "9.0.21",
+    "hash": "sha256-RNKEz2m+n3MVI6Sksre6qK6/0dXUdoTkspB20VIA/C8="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 11ef44289c22..00b87632cbbd 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.24.2793";
+  version = "0.24.2864";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sukqI4c05fpZS/wqDpvwiQ4AtCQtgm+ifGo3/lQJYxc=";
+    hash = "sha256-mapDntw63czimjFP0B7baLyUdpflbPbS7opRzy0XnDw=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
