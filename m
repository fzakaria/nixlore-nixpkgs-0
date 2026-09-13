From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] emacs.pkgs.hermes: 0.6.0 -> 0.7.0
Date: Sun, 13 Sep 2026 04:10:46 +0000
Message-ID: <562769.patch.863ef8e8567d@nixpkgs.nixlore.dev>
In-Reply-To: <562769@nixpkgs.nixlore.dev>
References: <562769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562769/commits/863ef8e8567d634f0d70523ee6653a7ebe89fdd3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also bump the -devel variant.
---
 .../editors/emacs/elisp-packages/nongnu-devel-generated.nix | 6 +++---
 .../editors/emacs/elisp-packages/nongnu-generated.nix       | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix
index fefdb6f9dfa9..b35517e940d2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix
@@ -3032,10 +3032,10 @@
     elpaBuild {
       pname = "hermes";
       ename = "hermes";
-      version = "0.6.0.0.20260912.4";
+      version = "0.7.0.0.20260914.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu-devel/hermes-0.6.0.0.20260912.4.tar";
-        sha256 = "04l04n9sg7fsz89hfc8vchcjl6hbalv7j3mwblpkiqwa9yryfizc";
+        url = "https://elpa.nongnu.org/nongnu-devel/hermes-0.7.0.0.20260914.0.tar";
+        sha256 = "0py584fqw4qdvwjkn7dcsydnvc9b6hk08b627zb1fj01ysfvqnrm";
       };
       packageRequires = [
         keymap-popup
diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
index 5289c6723487..bda6c4f4a2f2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
@@ -3049,10 +3049,10 @@
     elpaBuild {
       pname = "hermes";
       ename = "hermes";
-      version = "0.6.0";
+      version = "0.7.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/hermes-0.6.0.tar";
-        sha256 = "148qm8p0qy3g914hc7nx7wv2n90d4d1mxx4s3q0xxkzv6fi4i9z7";
+        url = "https://elpa.nongnu.org/nongnu/hermes-0.7.0.tar";
+        sha256 = "0g2rqq1r1np0z1f0kqqfnrnixq729v84gq0frhc6d3rmrp6lv0z1";
       };
       packageRequires = [
         keymap-popup
