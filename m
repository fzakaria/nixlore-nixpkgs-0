From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: 1.3.0 -> 1.3.1
Date: Sat, 30 May 2026 04:11:09 +0000
Message-ID: <525832.patch.2d38bc350af1@nixpkgs.nixlore.dev>
In-Reply-To: <525832@nixpkgs.nixlore.dev>
References: <525832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525832/commits/2d38bc350af1de60838c1199a960b8df43768cdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/primp/Cargo.lock           | 28 ++++++-------------
 .../python-modules/primp/default.nix          |  4 +--
 2 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/primp/Cargo.lock b/pkgs/development/python-modules/primp/Cargo.lock
index 059b2c31fcc3..4fb2cff4a67f 100644
--- a/pkgs/development/python-modules/primp/Cargo.lock
+++ b/pkgs/development/python-modules/primp/Cargo.lock
@@ -1056,7 +1056,7 @@ dependencies = [
  "resolv-conf",
  "rustls",
  "smallvec",
- "system-configuration 0.7.0",
+ "system-configuration",
  "thiserror 2.0.18",
  "tokio",
  "tokio-rustls",
@@ -2043,7 +2043,7 @@ dependencies = [
 
 [[package]]
 name = "primp"
-version = "1.3.0"
+version = "1.3.1"
 dependencies = [
  "criterion",
  "http",
@@ -2059,7 +2059,7 @@ dependencies = [
 
 [[package]]
 name = "primp-h2"
-version = "0.4.14"
+version = "0.4.15"
 dependencies = [
  "atomic-waker",
  "bytes",
@@ -2084,7 +2084,7 @@ dependencies = [
 
 [[package]]
 name = "primp-hyper"
-version = "1.9.0"
+version = "1.9.1"
 dependencies = [
  "atomic-waker",
  "bytes",
@@ -2133,12 +2133,11 @@ dependencies = [
 
 [[package]]
 name = "primp-hyper-util"
-version = "0.1.21"
+version = "0.1.22"
 dependencies = [
  "base64",
  "bytes",
  "futures-channel",
- "futures-core",
  "futures-util",
  "http",
  "http-body",
@@ -2151,7 +2150,7 @@ dependencies = [
  "pretty_env_logger",
  "primp-hyper",
  "socket2",
- "system-configuration 0.6.1",
+ "system-configuration",
  "tokio",
  "tokio-test",
  "tower-layer",
@@ -2163,7 +2162,7 @@ dependencies = [
 
 [[package]]
 name = "primp-python"
-version = "1.3.0"
+version = "1.3.1"
 dependencies = [
  "anyhow",
  "bytes",
@@ -2188,7 +2187,7 @@ dependencies = [
 
 [[package]]
 name = "primp-reqwest"
-version = "0.13.3"
+version = "0.13.4"
 dependencies = [
  "base64",
  "brotli",
@@ -3062,17 +3061,6 @@ dependencies = [
  "syn",
 ]
 
-[[package]]
-name = "system-configuration"
-version = "0.6.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3c879d448e9d986b661742763247d3693ed13609438cf3d006f51f5368a5ba6b"
-dependencies = [
- "bitflags",
- "core-foundation 0.9.4",
- "system-configuration-sys",
-]
-
 [[package]]
 name = "system-configuration"
 version = "0.7.0"
diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 2553e37d0e7a..d0cc66496fb9 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U97m1oiLFuFRJLjScaFOARiFLqr4KzEgvlYTfRomsbw=";
+    hash = "sha256-VNb/U68NXmfH7eY8JOEk0z2yOUD4R/kFI1IShWS0pU4=";
   };
 
   # The Cargo.lock is not pushed upstream
