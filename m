From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages."http_parser.rb": 0.8.0 -> 0.8.1
Date: Wed, 25 Nov 2026 15:10:43 +0000
Message-ID: <593125.patch.2e85bb4f6f79@nixpkgs.nixlore.dev>
In-Reply-To: <593125@nixpkgs.nixlore.dev>
References: <593125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593125/commits/2e85bb4f6f79b7b9b930cb3d0907ad95abf31704
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.1 migrates the C extension to the TypedData API, which is required
to build against Ruby 4.1, where Data_Get_Struct and friends were removed.

Changes: https://github.com/tmm1/http_parser.rb/compare/v0.8.0...v0.8.1
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index dfb27a7e564d..5b197ddd9237 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1856,10 +1856,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gj4fmls0mf52dlr928gaq0c0cb0m3aqa9kaa6l0ikl2zbqk42as";
+      sha256 = "0yh924g697spcv4hfigyxgidhyy6a7b9007rnac57airbcadzs4s";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.1";
   };
   httpclient = {
     dependencies = [ "mutex_m" ];
