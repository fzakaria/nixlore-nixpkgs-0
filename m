From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.colorize: init at 1.1.0
Date: Mon, 15 Dec 2025 23:38:26 +0000
Message-ID: <471186.patch.026523a4a8ec@nixpkgs.nixlore.dev>
In-Reply-To: <471186@nixpkgs.nixlore.dev>
References: <471186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471186/commits/026523a4a8ec1102ae23646beffdfc878a084d6e
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile |  1 +
 pkgs/top-level/ruby-packages.nix                    | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 15beee6b0113..101ebf310d74 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -46,6 +46,7 @@ gem 'cocoapods-update-if-you-dare'
 gem 'cocoapods-whitelist'
 gem 'cocoapods-wholemodule'
 gem 'coderay'
+gem 'colorize'
 gem 'concurrent-ruby'
 gem 'curb'
 gem 'curses'
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index ab8da86f2c5c..3fecebde746a 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -899,6 +899,16 @@
     };
     version = "3.1.2";
   };
+  colorize = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dy8ryhcdzgmbvj7jpa1qq3bhhk1m7a2pz6ip0m6dxh30rzj7d9h";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
   commonmarker = {
     groups = [ "default" ];
     platforms = [ ];
