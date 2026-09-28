From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wally-cli: use the 2.0.1-osx tag
Date: Mon, 28 Sep 2026 17:21:34 +0000
Message-ID: <567951.patch.1803998d6a75@nixpkgs.nixlore.dev>
In-Reply-To: <567951@nixpkgs.nixlore.dev>
References: <567951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567951/commits/1803998d6a756bf15458dcfd026f328bbf7312ea
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wally-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wally-cli/package.nix b/pkgs/by-name/wa/wally-cli/package.nix
index 2132ee899a57..e369856be642 100644
--- a/pkgs/by-name/wa/wally-cli/package.nix
+++ b/pkgs/by-name/wa/wally-cli/package.nix
@@ -19,11 +19,12 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "zsa";
     repo = "wally-cli";
-    rev = "${finalAttrs.version}-linux";
-    sha256 = "NuyQHEygy4LNqLtrpdwfCR+fNy3ZUxOClVdRen6AXMc=";
+    # The newer of two 2.0.1 tags; fixes flashing on darwin.
+    tag = "${finalAttrs.version}-osx";
+    hash = "sha256-8CJreOB+I07oj9dnJIKNnyoekcBy9tmo5qBwYq3qY4E=";
   };
 
-  vendorHash = "sha256-HffgkuKmaOjTYi+jQ6vBlC50JqqbYiikURT6TCqL7e0=";
+  vendorHash = "sha256-m2QuNd0/cfAdFdVzctG+E7t/OsslcufXyh6HX2i1KKg=";
 
   meta = {
     description = "Tool to flash firmware to mechanical keyboards";
