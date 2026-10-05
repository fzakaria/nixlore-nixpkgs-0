From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 4.2.1-unstable-2026-09-23 -> 4.2.1-unstable-2026-09-29
Date: Mon, 05 Oct 2026 13:39:35 +0000
Message-ID: <570515.patch.e10435784a70@nixpkgs.nixlore.dev>
In-Reply-To: <570515@nixpkgs.nixlore.dev>
References: <570515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570515/commits/e10435784a708d81ea30fbb7db9ad9818b607537
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/deps.json   | 23 ++++++++++++-----------
 pkgs/by-name/ve/velocity/package.nix |  6 +++---
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index 4c51b72a31bb..db414bbcfa91 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -66,6 +66,7 @@
   },
   "com/squareup/okio#okio-jvm/3.6.0": {
    "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
+   "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
    "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
   },
   "com/squareup/okio#okio/3.6.0": {
@@ -1206,31 +1207,31 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jline#jline-native/4.3.1": {
-   "jar": "sha256-/5SrS8zDwVSURAgs4HonYMvxrU2uBOQ1CFl72AK8sjE=",
-   "pom": "sha256-GtgjRIisZV0MN6GKQgZQz5vu6ZlIrWQLxG0ERX61qR8="
+  "org/jline#jline-native/4.4.6": {
+   "jar": "sha256-lFINp0rSRTwOsbBBJWyZykGq93edKHPE4lHnJrr36VY=",
+   "pom": "sha256-7sqw9fmE2gt32/swoYZ8czPx0NXgylWdnYSkhqIsZJ4="
   },
   "org/jline#jline-parent/3.20.0": {
    "pom": "sha256-cXjGACAsS8Jux6S2IlXu829wVsrSpeYjnFdL7qXCEMo="
   },
-  "org/jline#jline-parent/4.3.1": {
-   "pom": "sha256-KE7hO/HegCVCPmekmMQ8nGkBU3zcY0jkyZx8sMd34Xw="
+  "org/jline#jline-parent/4.4.6": {
+   "pom": "sha256-zJzlerTqqqwoXe8ekK7AOwDHSYmztTgPE/ktuVNBvGk="
   },
   "org/jline#jline-reader/3.20.0": {
    "jar": "sha256-rNHJTR4iiqe3li9psh7Tqf2CjrOmPkuvkIaVTmJq8fA=",
    "pom": "sha256-2fF+3XIcAqExcgN21sB4eHgutrb6/rX/QkBKtXFD4TY="
   },
-  "org/jline#jline-terminal-jni/4.3.1": {
-   "jar": "sha256-HEhzeY82QSgnCHAT5CQZm87SnafIQh84UM/n8x8nTBw=",
-   "pom": "sha256-nppxnoPflSsnmONa8SnPK4Y0rhKgdbrF5+pSjowJfFs="
+  "org/jline#jline-terminal-ffm/4.4.6": {
+   "jar": "sha256-PGNa1RqVQb/B6cm84Q3ZUzuW0n7qHE2VX3IxJK3jcDo=",
+   "pom": "sha256-jQrdWzVMxCsVad+qCKYZRRZ9cT8DnpKLQQM1gwbElg0="
   },
   "org/jline#jline-terminal/3.20.0": {
    "jar": "sha256-EhJRcOeVUZum3IAQwHC1PHaq6StIXB43Uw5Uq13QjUM=",
    "pom": "sha256-EMo7z1F48YUH8hCmOtljeJaFM0OtHBKRoBmhFvIWpUg="
   },
-  "org/jline#jline-terminal/4.3.1": {
-   "jar": "sha256-JyknNjRx/b8vOHEL77/oZqzB7TRyBiqM7QKxZobye8w=",
-   "pom": "sha256-vwkp2Y0b/BrKJZIKT2zOOy9HSzrdl5KAyOM33dc2FRw="
+  "org/jline#jline-terminal/4.4.6": {
+   "jar": "sha256-SMkNGTo9VYl5dwcXU50RgB9PrHSxk9m2QpkUS9oAwR8=",
+   "pom": "sha256-uzVqWHnxkXySmuCzIzkHxYmu0cB7qWNXr9cGE0PgY6g="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 9f661d252cc4..19e40ad447c8 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "4.2.1-unstable-2026-09-23";
+  version = "4.2.1-unstable-2026-09-29";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "fb0f21f425a36a2ebe4a7c35d233b0e6771b81f6";
-    hash = "sha256-aaMoz8BGHu5J+RkL/kPwkGUWNFE3GBSR31xsokLzkxs=";
+    rev = "7fc49913145fc6195db95995eb622bf9f5592876";
+    hash = "sha256-jfq79ikpx2Lw+wJrMmJj+NhG4ARy5PtfHdT8SwoXNSY=";
   };
 
   nativeBuildInputs = [
