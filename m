From: "hackardoX" <hackardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamal: 2.6.1 -> 2.7.0
Date: Tue, 19 Aug 2025 00:45:29 +0000
Message-ID: <434877.patch.2ebbcb51600d@nixpkgs.nixlore.dev>
In-Reply-To: <434877@nixpkgs.nixlore.dev>
References: <434877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434877/commits/2ebbcb51600daea5b1d2b09683b0d9b1403279af
X-GitHub-Login: hackardoX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: hackardoX <hackardo@gmail.com>
---
 pkgs/by-name/ka/kamal/Gemfile.lock | 11 +++++------
 pkgs/by-name/ka/kamal/gemset.nix   | 16 ++++++++--------
 pkgs/by-name/ka/kamal/package.nix  |  1 -
 3 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ka/kamal/Gemfile.lock b/pkgs/by-name/ka/kamal/Gemfile.lock
index 00f2d9fd0457..725fa45275ce 100644
--- a/pkgs/by-name/ka/kamal/Gemfile.lock
+++ b/pkgs/by-name/ka/kamal/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    activesupport (8.0.2)
+    activesupport (8.0.2.1)
       base64
       benchmark (>= 0.3)
       bigdecimal
@@ -27,7 +27,7 @@ GEM
     ed25519 (1.4.0)
     i18n (1.14.7)
       concurrent-ruby (~> 1.0)
-    kamal (2.6.1)
+    kamal (2.7.0)
       activesupport (>= 7.0)
       base64 (~> 0.2)
       bcrypt_pbkdf (~> 1.0)
@@ -45,7 +45,7 @@ GEM
     net-sftp (4.0.0)
       net-ssh (>= 5.0.0, < 8.0.0)
     net-ssh (7.3.0)
-    ostruct (0.6.1)
+    ostruct (0.6.3)
     securerandom (0.4.1)
     sshkit (1.24.0)
       base64
@@ -54,7 +54,7 @@ GEM
       net-sftp (>= 2.1.2)
       net-ssh (>= 2.8.0)
       ostruct
-    thor (1.3.2)
+    thor (1.4.0)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
     uri (1.0.3)
@@ -64,10 +64,9 @@ PLATFORMS
   arm64-darwin
   ruby
   x86_64-darwin
-  x86_64-linux
 
 DEPENDENCIES
   kamal
 
 BUNDLED WITH
-   2.5.22
+   2.6.9
diff --git a/pkgs/by-name/ka/kamal/gemset.nix b/pkgs/by-name/ka/kamal/gemset.nix
index 0e54671df57c..b728374518d5 100644
--- a/pkgs/by-name/ka/kamal/gemset.nix
+++ b/pkgs/by-name/ka/kamal/gemset.nix
@@ -18,10 +18,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pm40y64wfc50a9sj87kxvil2102rmpdcbv82zf0r40vlgdwsrc5";
+      sha256 = "1ik1sm5sizrsnr3di0klh7rvsy9r9mmd805fv5srk66as5psf184";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.0.2.1";
   };
   base64 = {
     groups = [ "default" ];
@@ -141,10 +141,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ak5yn5i99prqhyr0qry90lhi30z3qpyai8pkjs4nfs8b9fski0z";
+      sha256 = "1y5l2f1q484wbmlxiwdxsky0s44whj0y3xqp31m8hh57czcn7f36";
       type = "gem";
     };
-    version = "2.6.1";
+    version = "2.7.0";
   };
   logger = {
     groups = [ "default" ];
@@ -203,10 +203,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
       type = "gem";
     };
-    version = "0.6.1";
+    version = "0.6.3";
   };
   securerandom = {
     groups = [ "default" ];
@@ -241,10 +241,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      sha256 = "0gcarlmpfbmqnjvwfz44gdjhcmm634di7plcx2zdgwdhrhifhqw7";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.4.0";
   };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
diff --git a/pkgs/by-name/ka/kamal/package.nix b/pkgs/by-name/ka/kamal/package.nix
index 06fb650ba690..2bf89a9ca040 100644
--- a/pkgs/by-name/ka/kamal/package.nix
+++ b/pkgs/by-name/ka/kamal/package.nix
@@ -2,7 +2,6 @@
   lib,
   ruby,
   bundlerApp,
-  bundlerUpdateScript,
 }:
 
 bundlerApp {
