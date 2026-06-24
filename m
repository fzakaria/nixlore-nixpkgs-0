From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schleuder: refresh lockfile to fix build
Date: Wed, 24 Jun 2026 05:40:59 +0000
Message-ID: <534822.patch.b84a68a37908@nixpkgs.nixlore.dev>
In-Reply-To: <534822@nixpkgs.nixlore.dev>
References: <534822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534822/commits/b84a68a37908fbaed8d27871a664acab5150fb1a
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schleuder/Gemfile.lock | 2 +-
 pkgs/by-name/sc/schleuder/gemset.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schleuder/Gemfile.lock b/pkgs/by-name/sc/schleuder/Gemfile.lock
index 5fa592457fe8..2d2abbd04f64 100644
--- a/pkgs/by-name/sc/schleuder/Gemfile.lock
+++ b/pkgs/by-name/sc/schleuder/Gemfile.lock
@@ -20,7 +20,7 @@ GEM
     concurrent-ruby (1.3.1)
     daemons (1.4.1)
     eventmachine (1.2.7)
-    gpgme (2.0.24)
+    gpgme (2.0.26)
       mini_portile2 (~> 2.7)
     i18n (1.14.5)
       concurrent-ruby (~> 1.0)
diff --git a/pkgs/by-name/sc/schleuder/gemset.nix b/pkgs/by-name/sc/schleuder/gemset.nix
index 025c6aa9e997..f50cd8ed9ff9 100644
--- a/pkgs/by-name/sc/schleuder/gemset.nix
+++ b/pkgs/by-name/sc/schleuder/gemset.nix
@@ -97,10 +97,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r1vmql7w7ka5xzj1aqf8pk2a4sv0znwj2zkg1fgvd5b89qcvv2k";
+      sha256 = "sha256-Guv9Lrg7dFNB5vQW8xhZdWivWtTX0fVb+rTxB4Ejq6o=";
       type = "gem";
     };
-    version = "2.0.24";
+    version = "2.0.26";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
