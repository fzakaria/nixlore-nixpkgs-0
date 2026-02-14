From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] vimgolf: update gem dependencies
Date: Sat, 14 Feb 2026 15:27:57 +0000
Message-ID: <490421.patch.78b88977a0fe@nixpkgs.nixlore.dev>
In-Reply-To: <490421@nixpkgs.nixlore.dev>
References: <490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490421/commits/78b88977a0fef0717d9e090e9ffab4fd2e11dca8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimgolf/Gemfile.lock | 4 ++--
 pkgs/by-name/vi/vimgolf/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vimgolf/Gemfile.lock b/pkgs/by-name/vi/vimgolf/Gemfile.lock
index e9c451a72d7a..a7afafa0705e 100644
--- a/pkgs/by-name/vi/vimgolf/Gemfile.lock
+++ b/pkgs/by-name/vi/vimgolf/Gemfile.lock
@@ -4,7 +4,7 @@ GEM
     abbrev (0.1.2)
     highline (2.1.0)
     json_pure (2.8.1)
-    thor (1.3.2)
+    thor (1.5.0)
     vimgolf (0.5.0)
       highline (~> 2.0, >= 2.0.3)
       json_pure (~> 2.3, >= 2.3.1)
@@ -18,4 +18,4 @@ DEPENDENCIES
   vimgolf
 
 BUNDLED WITH
-   2.6.6
+   2.7.2
diff --git a/pkgs/by-name/vi/vimgolf/gemset.nix b/pkgs/by-name/vi/vimgolf/gemset.nix
index 1008e128e6b6..0cf73ab2262d 100644
--- a/pkgs/by-name/vi/vimgolf/gemset.nix
+++ b/pkgs/by-name/vi/vimgolf/gemset.nix
@@ -34,10 +34,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      sha256 = "0wsy88vg2mazl039392hqrcwvs5nb9kq8jhhrrclir2px1gybag3";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.5.0";
   };
   vimgolf = {
     dependencies = [
