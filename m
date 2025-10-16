From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collision: 3.10.0 -> 3.11.0
Date: Thu, 16 Oct 2025 01:08:45 +0000
Message-ID: <452437.patch.a621a993d586@nixpkgs.nixlore.dev>
In-Reply-To: <452437@nixpkgs.nixlore.dev>
References: <452437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452437/commits/a621a993d586dff679ef8fb30de013a87099e745
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8a8f9c735e9c869df0d08a17f2e366bc80e4ef0)
---
 pkgs/by-name/co/collision/package.nix |  4 ++--
 pkgs/by-name/co/collision/shards.nix  | 23 +++++++++--------------
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/co/collision/package.nix b/pkgs/by-name/co/collision/package.nix
index 8531bba760bc..e82651985f0d 100644
--- a/pkgs/by-name/co/collision/package.nix
+++ b/pkgs/by-name/co/collision/package.nix
@@ -21,13 +21,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "Collision";
-  version = "3.10.0";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Collision";
     rev = "v${version}";
-    hash = "sha256-ZXGhMicwlkXUw8I6HUNVxY4vCaVixdV76+wYn34Py6Q=";
+    hash = "sha256-OCFy7DFSRsqiw+b6zlJy9Us44zQXf150zVDu3GmclOk=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/co/collision/shards.nix b/pkgs/by-name/co/collision/shards.nix
index ed6012d41382..531500258461 100644
--- a/pkgs/by-name/co/collision/shards.nix
+++ b/pkgs/by-name/co/collision/shards.nix
@@ -1,40 +1,35 @@
 {
-  blake3 = {
+  "blake3" = {
     url = "https://github.com/geopjr/blake3.cr.git";
     rev = "v1.4.0";
     sha256 = "1kp3rqddcsjj15syfnfvsx694nmpjzxmgawnf7y7dxdakk3przlw";
   };
-  gettext = {
+  "gettext" = {
     url = "https://github.com/geopjr/gettext.cr.git";
     rev = "v1.0.0";
     sha256 = "1y27m4170rr4532j56grzhwbz8hj6z7j3zfkd0jnfwnsxclks1kc";
   };
-  gi-crystal = {
+  "gi-crystal" = {
     url = "https://github.com/hugopl/gi-crystal.git";
     rev = "v0.25.0";
     sha256 = "0lgs85khg6yzmw7vnkjxygrga1618440hayjc51jmjcfh2lff1k2";
   };
-  gtk4 = {
+  "gtk4" = {
     url = "https://github.com/hugopl/gtk4.cr.git";
     rev = "v0.17.0";
     sha256 = "0lv3nvsanxi4g2322zvkf1jxx5zgzaapk228vcw2cl0ja1drm06d";
   };
-  harfbuzz = {
+  "harfbuzz" = {
     url = "https://github.com/hugopl/harfbuzz.cr.git";
-    rev = "v0.2.0";
-    sha256 = "06wgqxwyib5416yp53j2iwcbr3bl4jjxb1flm7z103l365par694";
+    rev = "v0.2.1";
+    sha256 = "08zx5q1mm1h4lzfr38dk8nk7mx1y955zdjl6n48rl619bc1ywdpg";
   };
-  libadwaita = {
+  "libadwaita" = {
     url = "https://github.com/hugopl/libadwaita.cr.git";
     rev = "v0.1.0";
     sha256 = "13iqij1rwqdlsd9gls3gz4i4frlsda3yasdbbmrzpa8d3qm3p8yq";
   };
-  non-blocking-spawn = {
-    url = "https://github.com/geopjr/non-blocking-spawn.git";
-    rev = "v1.1.0";
-    sha256 = "1h43gskannylaai4dz2sjb6rds2h6slm1krg88inan12silhp66c";
-  };
-  pango = {
+  "pango" = {
     url = "https://github.com/hugopl/pango.cr.git";
     rev = "v0.3.1";
     sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
