From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.jekyll-webmention_io: 4.0.0 -> 4.1.0
Date: Sat, 13 Sep 2025 16:33:08 +0000
Message-ID: <442661.patch.56dc97ee9d79@nixpkgs.nixlore.dev>
In-Reply-To: <442661@nixpkgs.nixlore.dev>
References: <442661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442661/commits/56dc97ee9d791617ea6ebdb56181444a1a430cea
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 2e9f9bfb21e8..781b6c7cce22 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2125,10 +2125,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "003lwcl00l13c5r1i1zk5q1p8m50nv83w6h3j2mij6hs2aaz1zwb";
+      sha256 = "OOjCoBKKzgmylgDumA2H6+b+633Wox4dE4uHLqcbuA8=";
       type = "gem";
     };
-    version = "3.3.7";
+    version = "4.1.0";
   };
   jemoji = {
     dependencies = [
