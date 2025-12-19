From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-dts2repl: 0-unstable-2025-11-26 -> 0-unstable-2025-12-18
Date: Fri, 19 Dec 2025 23:17:52 +0000
Message-ID: <472545.patch.462bed251424@nixpkgs.nixlore.dev>
In-Reply-To: <472545@nixpkgs.nixlore.dev>
References: <472545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472545/commits/462bed2514249e6cdf267ad7d49fbbe2421fb9ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index 7845502b53ec..4d7378224e5e 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2025-11-26";
+  version = "0-unstable-2025-12-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "f0c3d27b0f190defce22eaba0cb3f0b410d5d3db";
-    hash = "sha256-Q90gF4UQqlRJ8Y116jp9gb/8hinpiTMg7QnXC7m2T+U=";
+    rev = "927f689d40c34fbe64f246abf9e6abf2d79f2fb5";
+    hash = "sha256-cR/rMXGOLNyQDJSg77AI8+sco446sQNI/4IuuWHLDhE=";
   };
 
   nativeBuildInputs = [
