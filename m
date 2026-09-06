From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-frdp: 0-unstable-2026-04-24 -> 0-unstable-2026-07-24
Date: Sun, 06 Sep 2026 17:40:51 +0000
Message-ID: <560617.patch.62440ef5b7cf@nixpkgs.nixlore.dev>
In-Reply-To: <560617@nixpkgs.nixlore.dev>
References: <560617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560617/commits/62440ef5b7cfca9b4bdd66de3c4a3848da6e338f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a crash[1] that makes gnome-connections unusable for RDP
connections.

[1] Moving the cursor over the remote window causes
fatal error "double free or corruption (out)".

(cherry picked from commit 0133f9be10ae70595f80e82370b102c5f569f85e)
---
 pkgs/by-name/gt/gtk-frdp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-frdp/package.nix b/pkgs/by-name/gt/gtk-frdp/package.nix
index 27a79d56f61b..c928e7f685ec 100644
--- a/pkgs/by-name/gt/gtk-frdp/package.nix
+++ b/pkgs/by-name/gt/gtk-frdp/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "gtk-frdp";
-  version = "0-unstable-2026-04-24";
+  version = "0-unstable-2026-07-24";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gtk-frdp";
-    rev = "05919e9958b655252a0e5572c215fc9aee0aa863";
-    hash = "sha256-SGSHsuv/XOLfjESRk9B2GV64zvrG8xGoaBoHO6EeAZw=";
+    rev = "83854a24e31d1c07519f6e4393fe280d3b59e080";
+    hash = "sha256-6f0irRBkpmOYrhXkeSR6ni55SJiltOfYRiwZy5V/VrE=";
   };
 
   nativeBuildInputs = [
