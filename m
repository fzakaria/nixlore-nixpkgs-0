From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadre: 1.0.4 -> 1.0.4
Date: Tue, 25 Aug 2026 17:03:22 +0000
Message-ID: <556458.patch.11d1807f2b8f@nixpkgs.nixlore.dev>
In-Reply-To: <556458@nixpkgs.nixlore.dev>
References: <556458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556458/commits/11d1807f2b8f3c0d4d4ad840a7a91b7725426fd8
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadre/Gemfile.lock | 4 ++--
 pkgs/by-name/ca/cadre/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cadre/Gemfile.lock b/pkgs/by-name/ca/cadre/Gemfile.lock
index 4e2b9a3b35a5..25fcc9099aa0 100644
--- a/pkgs/by-name/ca/cadre/Gemfile.lock
+++ b/pkgs/by-name/ca/cadre/Gemfile.lock
@@ -6,7 +6,7 @@ GEM
       tilt (> 1.0)
       valise (~> 1.2)
     thor (0.20.3)
-    tilt (2.6.0)
+    tilt (2.9.0)
     valise (1.2.1)
 
 PLATFORMS
@@ -16,4 +16,4 @@ DEPENDENCIES
   cadre (= 1.0.4)
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/ca/cadre/gemset.nix b/pkgs/by-name/ca/cadre/gemset.nix
index 7319ed4dbb0b..dba0aec6d6eb 100644
--- a/pkgs/by-name/ca/cadre/gemset.nix
+++ b/pkgs/by-name/ca/cadre/gemset.nix
@@ -29,10 +29,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
+      sha256 = "19d3k8ym9bj9j98zmc0pbjnwqdg4mqabnh8hm7lrdfhb5383amys";
       type = "gem";
     };
-    version = "2.6.0";
+    version = "2.9.0";
   };
   valise = {
     groups = [ "default" ];
