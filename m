From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisparr_3: 3.6.4-release.1865 -> 3.6.5-release.1886
Date: Sun, 18 Oct 2026 10:13:54 +0000
Message-ID: <575553.patch.7943059297d9@nixpkgs.nixlore.dev>
In-Reply-To: <575553@nixpkgs.nixlore.dev>
References: <575553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575553/commits/7943059297d928c22d9cac4e36ffd2ed391b7ea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/deps.json   | 142 ++++++++++++++++++-------
 pkgs/by-name/wh/whisparr_3/package.nix |   6 +-
 2 files changed, 104 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/deps.json b/pkgs/by-name/wh/whisparr_3/deps.json
index 2a2697534bd7..8b565b0da6db 100644
--- a/pkgs/by-name/wh/whisparr_3/deps.json
+++ b/pkgs/by-name/wh/whisparr_3/deps.json
@@ -6,13 +6,13 @@
   },
   {
     "pname": "Castle.Core",
-    "version": "5.1.1",
-    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
+    "version": "5.2.1",
+    "hash": "sha256-uNe//PCnYGLhxxQpLDyTQuoIH5u7dGDlyjc2wqAQ4D4="
   },
   {
     "pname": "coverlet.collector",
-    "version": "10.0.1",
-    "hash": "sha256-6nZ5qWvy1SPYM9SfYbZEdGGrErdnOPluZXgJJ/hiarw="
+    "version": "10.1.0",
+    "hash": "sha256-5Gb/tG/PFbiN4YPyFLrMzszGJCBcbsYECEj5DsyWL8s="
   },
   {
     "pname": "Dapper",
@@ -86,8 +86,8 @@
   },
   {
     "pname": "FluentValidation",
-    "version": "12.1.1",
-    "hash": "sha256-lyAUmtH266O3GsYQUwNKjeDM2Fq3vs8EsQRxT5AxVRs="
+    "version": "12.2.0",
+    "hash": "sha256-hytCohgfVl4tG+rf3yC2zLBrW0c5gK0SAPROTb7uxqU="
   },
   {
     "pname": "FuzzySharp",
@@ -121,8 +121,8 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.18.0",
-    "hash": "sha256-Vl03IkfUuOJWYucURuKpGmKeVmfE9ofm9TTWWTfgFVE="
+    "version": "4.18.1",
+    "hash": "sha256-w3ncBmlPkTTfKH87ZPhKg4ZaLseFmwfcttqsO6NuBjo="
   },
   {
     "pname": "Microsoft.ApplicationInsights",
@@ -371,28 +371,33 @@
   },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "2.3.3",
-    "hash": "sha256-Doo1IAwnDlbqyg2Q6p82RuYYAQ7VkJnY4Pn9MDZqCOs="
+    "version": "2.4.1",
+    "hash": "sha256-WTwczmEqomSSPBiwqQbnfplwPIXiNf0q03Kr3+DPhbc="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "2.3.3",
-    "hash": "sha256-YAgHS3B0LwRvIHer285QuSrYCO5FcSpAXazL5pNHB4Y="
+    "version": "2.4.1",
+    "hash": "sha256-mLii6ywdg2ASiOl7GwWrTwqSsDTC8ehsStnECwGkV2Y="
   },
   {
     "pname": "Microsoft.Testing.Extensions.VSTestBridge",
-    "version": "2.3.3",
-    "hash": "sha256-/UlwUEIwQyNZxdD0jNcV34ZJ20aLe2kWQTvH3LOIHes="
+    "version": "2.4.1",
+    "hash": "sha256-zAiMfafM7RrmCj5XVRkejlqf86U3n8DnCVGhwlbZonQ="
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
+  },
+  {
+    "pname": "Microsoft.TestPlatform.AdapterUtilities",
+    "version": "18.10.1",
+    "hash": "sha256-HacQCF9MS+pdn1bgEgwv+doDGZUh4c1/lgnyn7o9YKk="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
@@ -401,8 +406,8 @@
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
@@ -416,8 +421,8 @@
   },
   {
     "pname": "MimeKit",
-    "version": "4.18.0",
-    "hash": "sha256-ZQit9wt01RoZk8zTBLRmvaz0EpQRJRil4UP77iq5tyw="
+    "version": "4.18.1",
+    "hash": "sha256-W15tP12RW7aPyzlHD0eJ+5TDwggQkjZ3Hih+qDyyQYs="
   },
   {
     "pname": "Mono.Nat",
@@ -437,8 +442,8 @@
   },
   {
     "pname": "Moq",
-    "version": "4.20.72",
-    "hash": "sha256-+uAc/6xtzij9YnmZrhZwc+4vUgx6cppZsWQli3CGQ8o="
+    "version": "4.21.0",
+    "hash": "sha256-Jm2ZIEAxGRuEloX6yqa/qtKMuaSD956bmZ96GIVbmms="
   },
   {
     "pname": "NBuilder",
@@ -450,6 +455,66 @@
     "version": "1.6.1",
     "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
   },
+  {
+    "pname": "NetVips",
+    "version": "3.2.0",
+    "hash": "sha256-170GHh2PS7rYu4kdfsdjG4QdPitfOy4JhaqIfBpseGY="
+  },
+  {
+    "pname": "NetVips.Native",
+    "version": "8.18.7",
+    "hash": "sha256-TeuDHDpwOCLGaPfCNkfI+M3FfMZgGL9VZc2IosaFgC0="
+  },
+  {
+    "pname": "NetVips.Native.linux-arm",
+    "version": "8.18.7",
+    "hash": "sha256-JdvxoadeS43GZRo6P3snDfK7N1IOBIz7CQV9jQW7sIA="
+  },
+  {
+    "pname": "NetVips.Native.linux-arm64",
+    "version": "8.18.7",
+    "hash": "sha256-SS3KoAMiZYnhsxx3gRizuEaX469Hs8rWn52ruNRZ3Lg="
+  },
+  {
+    "pname": "NetVips.Native.linux-musl-arm64",
+    "version": "8.18.7",
+    "hash": "sha256-4kgoWpwpdM61AQrfsHoBck7x66pDWfyX00/p4PNnn5c="
+  },
+  {
+    "pname": "NetVips.Native.linux-musl-x64",
+    "version": "8.18.7",
+    "hash": "sha256-5NGb0UCfyw4ROFLl2kkb6oXrqE7+H5+I26aPvAfZKM4="
+  },
+  {
+    "pname": "NetVips.Native.linux-x64",
+    "version": "8.18.7",
+    "hash": "sha256-OghCD9BJ6TozDI5qxn5fZ4S19hX1sfLDc6V72rppG00="
+  },
+  {
+    "pname": "NetVips.Native.osx-arm64",
+    "version": "8.18.7",
+    "hash": "sha256-djBchNuQ6uBDkJUK2gsFxUdkUbT1lmNWafqGa3wKCZY="
+  },
+  {
+    "pname": "NetVips.Native.osx-x64",
+    "version": "8.18.7",
+    "hash": "sha256-A59nsq36+LKyiZgyzUBrOub+tTPL6QbWPrwgN5gwBno="
+  },
+  {
+    "pname": "NetVips.Native.win-arm64",
+    "version": "8.18.7",
+    "hash": "sha256-t/Zvqj2DrA0slVEMLgqdFJbh3eM3+Q9TLB7+VGswb9A="
+  },
+  {
+    "pname": "NetVips.Native.win-x64",
+    "version": "8.18.7",
+    "hash": "sha256-GTpbaqJ8ZZN5sLa76q+6CU569eUJMK+Nd6kQdTUIL5s="
+  },
+  {
+    "pname": "NetVips.Native.win-x86",
+    "version": "8.18.7",
+    "hash": "sha256-mmIc9Ewf7OTrmfZJjjy+eFkGj93/HqT3phFx2zHlBII="
+  },
   {
     "pname": "Newtonsoft.Json",
     "version": "13.0.4",
@@ -502,8 +567,8 @@
   },
   {
     "pname": "NUnit3TestAdapter",
-    "version": "6.3.0",
-    "hash": "sha256-1ahawX6sXR1gg9yzhi03CWeYBeCtSsruICjWYJnVbPk="
+    "version": "6.3.1",
+    "hash": "sha256-68x3oGv4YbX2UN9GHbLt53QwOOzlB5KIeH2tTDUPkBs="
   },
   {
     "pname": "NunitXml.TestLogger",
@@ -552,19 +617,14 @@
   },
   {
     "pname": "Sentry",
-    "version": "6.11.1",
-    "hash": "sha256-D3mkE7PLT5MmTOOdvG6lWAo7lt5zo9+PNzb3zQkEJcA="
+    "version": "6.12.0",
+    "hash": "sha256-EtVfue50YbpfJLkzH6pG7mNtRMbYH5bLqYEgPyzZQHk="
   },
   {
     "pname": "SharpZipLib",
     "version": "1.4.2",
     "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
   },
-  {
-    "pname": "SixLabors.ImageSharp",
-    "version": "3.1.12",
-    "hash": "sha256-FR8v74w4P/1AZdW5ARW0y8zgDqLtvhxQmL1CKv68xR0="
-  },
   {
     "pname": "SourceGear.sqlite3",
     "version": "3.53.4",
@@ -572,23 +632,23 @@
   },
   {
     "pname": "Swashbuckle.AspNetCore.Annotations",
-    "version": "10.2.3",
-    "hash": "sha256-gIS3OGJ1/sxO4BVAWvaDmtom81SeVBKBNN6NJyfHSrs="
+    "version": "10.3.0",
+    "hash": "sha256-6C0wnsda7SyAS4/OTwuCpeGvGNfF7DPul8gHHiCBEvo="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Swagger",
-    "version": "10.2.3",
-    "hash": "sha256-dTqnBh1DI/K3oSngYOMrXPmXDxMQPjCAMEQTOBcaKKs="
+    "version": "10.3.0",
+    "hash": "sha256-9N1a0Bawa4BmcpoOXfs67yvSPnlSyyJOBjiH80Fy5zg="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerGen",
-    "version": "10.2.3",
-    "hash": "sha256-6qF5z995SAqq0AkwSI4mK70Boww08amhW/YTOmUuLh8="
+    "version": "10.3.0",
+    "hash": "sha256-rMUQQuuIWpsf0aW97FA4Pg7ILDbHtE2E1Y3h9/4J8Os="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerUI",
-    "version": "10.2.3",
-    "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
+    "version": "10.3.0",
+    "hash": "sha256-+ulNdMXoRT4tolOqD+uokroWVteH2HHtRDqzZyOo3N0="
   },
   {
     "pname": "System.ComponentModel.Annotations",
diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index 3377e59270fc..f76bc081af72 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -16,13 +16,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "whisparr";
-  version = "3.6.4-release.1865";
+  version = "3.6.5-release.1886";
 
   src = fetchFromGitHub {
     owner = "Whisparr";
     repo = "Whisparr-Eros";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PCEzbJykKOr3hFzdxB4VMDKhtX89uSdFt/Q2Khvn4Eg=";
+    hash = "sha256-evJ4wJynWKK4WK3m1/QMd5hfEr4yaSu5tcAYVGhbw+c=";
   };
 
   __structuredAttrs = true;
@@ -109,7 +109,7 @@ buildDotnetModule (finalAttrs: {
 
       yarnOfflineCache = fetchYarnDeps {
         yarnLock = "${finalAttrs.src}/yarn.lock";
-        hash = "sha256-ROqqIz31tnmkpKUZmKsx3FDYzFluUMH5S3srktwcMCM=";
+        hash = "sha256-wsHtPZ2K5+fBRAVUuqk81jip37NHG0rV0DojfejiR1o=";
       };
 
       installPhase = ''
