From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certdump: 0-unstable-2023-12-25 -> 0-unstable-2026-11-11
Date: Thu, 03 Dec 2026 08:10:43 +0000
Message-ID: <596961.patch.f65ec04fc789@nixpkgs.nixlore.dev>
In-Reply-To: <596961@nixpkgs.nixlore.dev>
References: <596961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596961/commits/f65ec04fc789fc736916f9f42869a7a839f32d1e
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certdump/deps.json   | 104 ++++-----------------------
 pkgs/by-name/ce/certdump/package.nix |  15 +++-
 2 files changed, 24 insertions(+), 95 deletions(-)

diff --git a/pkgs/by-name/ce/certdump/deps.json b/pkgs/by-name/ce/certdump/deps.json
index 6fc91746fa69..25d58224329a 100644
--- a/pkgs/by-name/ce/certdump/deps.json
+++ b/pkgs/by-name/ce/certdump/deps.json
@@ -4,70 +4,15 @@
     "version": "2.9.1",
     "hash": "sha256-ApU9y1yX60daSjPk3KYDBeJ7XZByKW8hse9NRZGcjeo="
   },
-  {
-    "pname": "Microsoft.AspNetCore.App.Ref",
-    "version": "5.0.0",
-    "hash": "sha256-z22ZDldoIlDUYeF9Rje0aVPlYAGKIpdj5wDzn1CW+jQ="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
-    "version": "5.0.17",
-    "hash": "sha256-ELWBHK+1ijGTvq1BsK/vJx/MNqKS8daZgrQ0Tj9+faA="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
-    "version": "5.0.17",
-    "hash": "sha256-iHn2yGpaL5EM8L7nJJ2aRCIZ+kE98NS+KWUvrWnjzhg="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
-    "version": "5.0.17",
-    "hash": "sha256-TdhOyPN+WA27WFd3PLKdsC+bbyNidOiOOuz/WpHDe+M="
-  },
   {
     "pname": "Microsoft.DotNet.ILCompiler",
-    "version": "8.0.0",
-    "hash": "sha256-GquIuTqNcQfciyhmtzWUgyedHSm+Bhultnt/ai7ODt0="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
-    "version": "5.0.17",
-    "hash": "sha256-a8FLTWaNL6TknXDx+YFwLzcDn7nuq3l9yN2UUrHfZx8="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.linux-x64",
-    "version": "5.0.17",
-    "hash": "sha256-exMpVamk8ZzfCQDQcDmQDYJplDcOOU99ic7NSDKUgtE="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.osx-x64",
-    "version": "5.0.17",
-    "hash": "sha256-bDgVacWuwDTJqEL/RbZ2gS9EGexx0OGZsYPnHQPh5Qk="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Ref",
-    "version": "5.0.0",
-    "hash": "sha256-kQ8wpR4crWoqy/jrskat34Y3Nr3nbxoSpEPMnxycwtw="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
-    "version": "5.0.17",
-    "hash": "sha256-2KU5RRHGbkCA+lCEH5QaBHma1AZqVLWBws7IKxBWkJs="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
-    "version": "5.0.17",
-    "hash": "sha256-2NpVvrbqct3M1fKiSe/zyt41mf1aV6WUdxIlJod27Ek="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
-    "version": "5.0.17",
-    "hash": "sha256-V1arT33a215ZP+Jo/vkrhko78FsA8X8XujZ6jUKfBd4="
+    "version": "11.0.0",
+    "hash": "sha256-Dfb0wPLTjMIGoGRhEL/YqqdIxxr0yk/mfUHYjKpxuho="
   },
   {
     "pname": "PeNet",
-    "version": "4.0.4",
-    "hash": "sha256-gB2UeQG98bPThdkRbCFvsUCZ5sV1nttekzwRncH8LzY="
+    "version": "5.1.0",
+    "hash": "sha256-8E/RiK1JuH5gs1e58VRIlkZHZC0cxFS5bESai6qzuMk="
   },
   {
     "pname": "PeNet.Asn1",
@@ -76,47 +21,22 @@
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.0",
-    "hash": "sha256-FAUyhIBscbLUBl4cjSOwRg1hjkCv2BnzuHo0mMx6gWw="
+    "version": "11.0.0",
+    "hash": "sha256-w+sXAkthxY0waTE7DWBMvz/Z6SOzQcCi6wkwuVmIJbk="
   },
   {
     "pname": "runtime.linux-x64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.0",
-    "hash": "sha256-U8eg1gToprOmFmZ+Gqb+nTgnKpMjxMDFnokuRDISp0k="
+    "version": "11.0.0",
+    "hash": "sha256-d9JQzOYOksi+v6eNNB5DXhNsgl+wwW76Z87qr7XvfW8="
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.0",
-    "hash": "sha256-QWWThct6kebcbzaOKbeIULJ6CnWTf6fupPGSFYDU760="
-  },
-  {
-    "pname": "runtime.osx-x64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.0",
-    "hash": "sha256-eeKWNQpYFc261S7mS34JXvHY+XOhhhl793XkUdFUUpo="
-  },
-  {
-    "pname": "System.Buffers",
-    "version": "4.5.1",
-    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
-  },
-  {
-    "pname": "System.Formats.Asn1",
-    "version": "8.0.0",
-    "hash": "sha256-AVMl6N3SG2AqAcQHFruf2QDQeQIC3CICxID+Sh0vBxI="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.5",
-    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
-  },
-  {
-    "pname": "System.Security.Cryptography.Cng",
-    "version": "5.0.0",
-    "hash": "sha256-nOJP3vdmQaYA07TI373OvZX6uWshETipvi5KpL7oExo="
+    "version": "11.0.0",
+    "hash": "sha256-ARfKfMroK1qXAoA/KuIAQttOulTnhP0Z9yfdwKw8zM4="
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "8.0.0",
-    "hash": "sha256-yqfIIeZchsII2KdcxJyApZNzxM/VKknjs25gDWlweBI="
+    "version": "8.0.1",
+    "hash": "sha256-KMNIkJ3yQ/5O6WIhPjyAIarsvIMhkp26A6aby5KkneU="
   }
 ]
diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
index 7afa09ab5eaa..c5619f0f3c6f 100644
--- a/pkgs/by-name/ce/certdump/package.nix
+++ b/pkgs/by-name/ce/certdump/package.nix
@@ -1,21 +1,30 @@
 {
   lib,
   buildDotnetModule,
+  dotnetCorePackages,
   fetchFromGitHub,
   stdenv,
 }:
 
 buildDotnetModule {
   pname = "certdump";
-  version = "0-unstable-2023-12-25";
+  version = "0-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "secana";
     repo = "CertDump";
-    rev = "a834da24ee18503109631d836540a2b0cb481517";
-    hash = "sha256-86s6KLP0DliKOr0fVId7SGN333b7HkiL5p/q0vazwMc=";
+    rev = "04c53c1c7de2dff6a8b51841b2cc58b801ae0c0b";
+    hash = "sha256-TATWOe60d71vTHt//Fo66zNBqRelwiE4XEvNkzKkuGE=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+
+  patchPhase = ''
+    substituteInPlace CertDump/CertDump.csproj \
+      --replace-fail net5.0 net10.0
+  '';
+
   projectFile = [ "CertDump.sln" ];
   nugetDeps = ./deps.json;
 
