From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.24.2864 -> 0.24.2949
Date: Wed, 28 Oct 2026 14:49:31 +0000
Message-ID: <580082.patch.a3f1811ee44c@nixpkgs.nixlore.dev>
In-Reply-To: <580082@nixpkgs.nixlore.dev>
References: <580082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580082/commits/a3f1811ee44cf18e50c50fb778351c980375ff9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackett/deps.json   | 100 ++++++++++++++--------------
 pkgs/by-name/ja/jackett/package.nix |   4 +-
 2 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index 39cb8a0ace53..575ead1a8e19 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.8.4",
-    "hash": "sha256-nC5xsx2V7/T/fZXuYc4J86jm5k5Rdhao3aohaBmv/2E="
+    "version": "1.8.6",
+    "hash": "sha256-mwlYgLKSPFllosNSqik8+Yhr7ezZL6NI0wfUK6obsI0="
   },
   {
     "pname": "AngleSharp.Xml",
@@ -61,18 +61,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "9.0.21",
-    "hash": "sha256-ZvGiD3SbrGnp1wdLHgi7mpGi9lh1p4+1AoYwXUMWpNs="
+    "version": "9.0.22",
+    "hash": "sha256-3E0qfLwMqHu+Nu99CabROgMGoZbZ/NRh3gDCPHbAEPQ="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "9.0.21",
-    "hash": "sha256-9CzB9GsQhSzh7As/VSeXT5ZAONrpCKQlFb1IibidQow="
+    "version": "9.0.22",
+    "hash": "sha256-EpXryy5Z8S9DZiPF7RY9n9Hd0CeXOGpMI36PIb7n49U="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-pW1eG1LJu50CVRDBGpGCMjpqfScwOSoqx9ikx8bQGwA="
+    "version": "9.0.22",
+    "hash": "sha256-eYuVULifBsdd5t9SEFnQ/KbGRgvIPC7HQwqyO0dtK5g="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
@@ -91,13 +91,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "9.0.21",
-    "hash": "sha256-z521uJjCbdhSX9vL3rf2epY9FdA5IZJ5hrXAOhnmnNo="
+    "version": "9.0.22",
+    "hash": "sha256-7Lrvabr7SO5rEzxBxD7NO1ei2R9icJrzjisE+NeR04k="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "9.0.21",
-    "hash": "sha256-qwi5Y00cwsbDcH9zjZQN05MfHIGgbnnfRUwH9G+LGtU="
+    "version": "9.0.22",
+    "hash": "sha256-DYgMKDVK/8hODXaEMYiUlmRUHJnrmYi0PyoOKCidmyA="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
@@ -126,8 +126,8 @@
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "9.0.21",
-    "hash": "sha256-e/adWJG6XZQobbKZe9btSnRzZm5l2PJ+SeDigQMxCt0="
+    "version": "9.0.22",
+    "hash": "sha256-Y+jfU82hQrWMnF5zwkVPNSj4kP7JN3ZYNWWa/kPqpew="
   },
   {
     "pname": "Microsoft.Bcl.TimeProvider",
@@ -146,8 +146,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "9.0.21",
-    "hash": "sha256-H6sNyMK9w17jvLBpr8mbEzg6uTRKw+UKIk9fBYO8ZQo="
+    "version": "9.0.22",
+    "hash": "sha256-wh/0o14UEXwT+NKkDSOwtOxh8JG00gjvZYktgGLLDug="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -156,8 +156,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-Rmb4W+K/QkZhgRzTDD0gbNts+VHwBKbsousGlBnLVd4="
+    "version": "9.0.22",
+    "hash": "sha256-GsscDdKSFry6No4yCPTMYcNpE/HjyFIPQ/xXSamyTyw="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -171,23 +171,23 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-SnnU+jexhU0O9HIt8pTG1pBlHwgppBSCHt/ts2nSkrM="
+    "version": "9.0.22",
+    "hash": "sha256-tlXh8BIq8BmtNgk1a2q1JHkkMbI4nuhtN/+zoR0+AZg="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-Cm4frjA1Uth2FBGFoxjlcctLa+CM6hb0g2RYp8nGyNU="
+    "version": "9.0.22",
+    "hash": "sha256-3mKYNSMWtw6Ar0zIIw2OdFqn053wl6nFAnIaz2k94NM="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-7JUFS7vN5bgHRvolRHBlzwPH1aBCuHV2x7043E2wwsk="
+    "version": "9.0.22",
+    "hash": "sha256-xXDd8Nw5mDDPJUW+1/detDC4jkSSWpI9lIJTWuQslF0="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-UgI9XGgY5kcbbq5WASn439SZB6i4TblhT54/ELxTZhs="
+    "version": "9.0.22",
+    "hash": "sha256-+enIYTkqvJfogPyF2gSeEhACqvG9taTbN5xHh/qvAV0="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -201,8 +201,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.21",
-    "hash": "sha256-9AQ0KDxipp0eC04kaWCCMcWtZwnkCwy3ViuED5fvVMw="
+    "version": "9.0.22",
+    "hash": "sha256-HJCPg6nvnAHo1Ta4KEjrbLD9Cr21U9q1RuNCaONFkjo="
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
@@ -221,8 +221,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.21",
-    "hash": "sha256-YR7lUBx09N6EwxpkwBNjnWhd50OpYFwRxnjFE+3i8I8="
+    "version": "9.0.22",
+    "hash": "sha256-dqig809KFfuU56c2AuVHq3U/X+3XBBXAeFe8lVsMO7M="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -231,8 +231,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.21",
-    "hash": "sha256-hUj3w0GL+Ci1IKWShOcAFWCniYc8ki/UOXj5tzyZdZ0="
+    "version": "9.0.22",
+    "hash": "sha256-CSbolVyM+K+Y24XkBzlSS/MiF+jm7Pyp0yT1kutDU0E="
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
@@ -461,8 +461,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "9.0.21",
-    "hash": "sha256-d9dSLPL5kgQ+xHSxjwNEFSc6lyXFqcIYYi6ql4P8qQs="
+    "version": "9.0.22",
+    "hash": "sha256-96VJNovTmgAcOiSM2Afw4fInXfIdBxObjq8USdw9NJU="
   },
   {
     "pname": "System.Drawing.Common",
@@ -486,8 +486,8 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "9.0.21",
-    "hash": "sha256-grxZx12BSWBoyk6P/qeWdOlfjdQ+I4AjbZzBqQoAccw="
+    "version": "9.0.22",
+    "hash": "sha256-NTJNmTDF8bagYvtyI9FiJNZEsHb+rRmQeMC80Iz5bmc="
   },
   {
     "pname": "System.Memory",
@@ -541,8 +541,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "9.0.21",
-    "hash": "sha256-qKRzgI7ntKKetMkXAi2UbWd6mv7NVl0XbrcZ/+KGq5s="
+    "version": "9.0.22",
+    "hash": "sha256-AR4Lr+i6HPdF/RXGfHXIDF2e9lRXbN6nW1LjcTQKj0Y="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -551,13 +551,13 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "9.0.21",
-    "hash": "sha256-v5cuHDO1sO1TvP9CwV5td3O+eUwJHct89QyrfLeb0KU="
+    "version": "9.0.22",
+    "hash": "sha256-kSU6HBh1aVqyxtfkdVJrB39hPdADmT+Dq5RpPYZjOhU="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "9.0.21",
-    "hash": "sha256-ZObzcHkBS1dydqrPYqRmD+BTtdqkQmnPiGoURpd7EvU="
+    "version": "9.0.22",
+    "hash": "sha256-xik1og1Z+wpYsX/Pn4vy58HDCWy9NwT/+i9UTFz/LfQ="
   },
   {
     "pname": "System.Security.Permissions",
@@ -571,13 +571,13 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "9.0.21",
-    "hash": "sha256-phBzGBYAx+PHPljBC8smyqb1P1H7YL84zh6THfA94gE="
+    "version": "9.0.22",
+    "hash": "sha256-72cgfWOpCfbK8QBJiOygoOgKrEfX6bFYLZYCwQoqGag="
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "9.0.21",
-    "hash": "sha256-M64Voi4q6lCUfbNcG2cGWEI4X4Pg8aWmdrVDs8ztoSA="
+    "version": "9.0.22",
+    "hash": "sha256-nZdHWQafYoovVJOmRVlOs7dsSxrntoIzTg6mSR2dit8="
   },
   {
     "pname": "System.Text.Encodings.Web",
@@ -586,13 +586,13 @@
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "9.0.21",
-    "hash": "sha256-qL2QabzfpJw5aOeQQJJSbh5lML5VdNxrU+mYuSStSfE="
+    "version": "9.0.22",
+    "hash": "sha256-Mc5jcOqWRLtxEhV07dhs4tQZIfcBxLLvqqz67oOcKAo="
   },
   {
     "pname": "System.Text.Json",
-    "version": "9.0.21",
-    "hash": "sha256-RNKEz2m+n3MVI6Sksre6qK6/0dXUdoTkspB20VIA/C8="
+    "version": "9.0.22",
+    "hash": "sha256-iKe+BNorwWQ3YfxP4r60P4sJTvlpSSstU/DUcCSQPJE="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 00b87632cbbd..0fbf536425c0 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.24.2864";
+  version = "0.24.2949";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mapDntw63czimjFP0B7baLyUdpflbPbS7opRzy0XnDw=";
+    hash = "sha256-TUQ0T8q7KbHvV1EuIH4HKVl3qDlqXd7oXgptAikGl98=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
