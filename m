From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 13.7.0 -> 13.7.5
Date: Thu, 06 Aug 2026 14:32:47 +0000
Message-ID: <549894.patch.849007a1d22b@nixpkgs.nixlore.dev>
In-Reply-To: <549894@nixpkgs.nixlore.dev>
References: <549894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549894/commits/849007a1d22bb1f7d9e94bf6b07e69020e608bb4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 42 ++++++++++++++--------------
 pkgs/by-name/li/libation/package.nix |  4 +--
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index 85a86d6df61e..5d4c8dcab68d 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -1,18 +1,18 @@
 [
   {
     "pname": "AAXClean",
-    "version": "3.0.2",
-    "hash": "sha256-orz5qHU440qYIPKP92aPHUALHP6+RphJWU8vYGl/2Qo="
+    "version": "3.1.0",
+    "hash": "sha256-ioLKntq4rmnMsSUxIHnZnob75e5mALSCOfdgzBqz+Sc="
   },
   {
     "pname": "AAXClean.Codecs",
-    "version": "3.0.2",
-    "hash": "sha256-IGWRj+Nr+bNMDNWSCj24LHAYkCZWpQXpimPzopg+hlg="
+    "version": "3.1.0",
+    "hash": "sha256-Czehb3Egrb2mEToacfRXzZ20B+VqhrxUEods7v8q1Zw="
   },
   {
     "pname": "AudibleApi",
-    "version": "10.3.1.1",
-    "hash": "sha256-XwbQnif59IrSKbSA3/RCd0QVdJ06R7fDs1Wz1bSxkzo="
+    "version": "10.3.4.1",
+    "hash": "sha256-yVUAaQmS6IkGoW71cBhINMhKonMi+s5djj7Va1R1TAI="
   },
   {
     "pname": "Avalonia",
@@ -156,18 +156,13 @@
   },
   {
     "pname": "Dinah.Core",
-    "version": "10.0.0.1",
-    "hash": "sha256-xKcoEa/JeuDNoIOBks8g3PMIpHvio9ptN7iLlIbCnhU="
-  },
-  {
-    "pname": "Dinah.Core",
-    "version": "10.2.0.1",
-    "hash": "sha256-VN1cFD8qEhXqUm88XwlII9B1zUib0cCgK7umCdU31I0="
+    "version": "10.2.1.1",
+    "hash": "sha256-Y481QEI7jYG3EuLJAALbY1w7vPFOsJU6WQLjOJHN6GM="
   },
   {
     "pname": "Dinah.EntityFrameworkCore",
-    "version": "10.2.0.1",
-    "hash": "sha256-uR6er2o9k1B5rxhbQ7JkO335jYYMWZ8/YUShFnveIf0="
+    "version": "10.2.1.1",
+    "hash": "sha256-LJVnCniYHl/U/fX0K+OgVipIGnAeFBLnpWquXB2JwSk="
   },
   {
     "pname": "DocumentFormat.OpenXml",
@@ -256,8 +251,8 @@
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "10.0.102",
-    "hash": "sha256-JobfcsngZ3NjWtrfb03ZiGQ0xLEXUeFjC5MRjBEJ+Qo="
+    "version": "10.0.301",
+    "hash": "sha256-y+d8j+OulVSjBKVKx72ojgwVvwJvFRcQ/xOu1CyBqOI="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
@@ -566,13 +561,13 @@
   },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "10.0.102",
-    "hash": "sha256-1aeVLhXNi4Fpi0w4zQ+85L7Sphe7k4gmMfxwWiFierM="
+    "version": "10.0.301",
+    "hash": "sha256-NRnGQCKuJPcpwEdKsro2jyIkuMIXL3INSnIgYwlM7Yc="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "10.0.102",
-    "hash": "sha256-5aBeXy674sKp6wrlpPb4Psht43mF1OMJkmEggsTGUDg="
+    "version": "10.0.301",
+    "hash": "sha256-41t4p268+RiaXsIDqLD4g3geOkS07UpJ37qm9jT7yp4="
   },
   {
     "pname": "Microsoft.VisualStudio.SolutionPersistence",
@@ -799,6 +794,11 @@
     "version": "10.0.0",
     "hash": "sha256-pN3tld926Fp0n5ZNjjzIJviUQrynlOAB0vhc1aoso6E="
   },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.10",
+    "hash": "sha256-TPzhNJAi0x/X5NoYu62MbRLB7GgVCneSqRDbV3aYQ0M="
+  },
   {
     "pname": "System.IO.Packaging",
     "version": "8.0.1",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 88a97b2fa456..fcc23f6918ed 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -16,13 +16,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "13.7.0";
+  version = "13.7.5";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-IFJbb/qtbxOG0lucjsuHGSuztG8KY+G3+HgScruO1g8=";
+    hash = "sha256-zk95eYZaZ5p+aLraggm8s/a1WDKBPiE1D34H7bM5iR0=";
   };
 
   sourceRoot = "${src.name}/Source";
