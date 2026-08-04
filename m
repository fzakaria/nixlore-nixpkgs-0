From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_maintainers:_cvengler_=E2=86=92_cve?=
Date: Tue, 04 Aug 2026 08:29:47 +0000
Message-ID: <549058.patch.fb770b5806ab@nixpkgs.nixlore.dev>
In-Reply-To: <549058@nixpkgs.nixlore.dev>
References: <549058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549058/commits/fb770b5806ab3c6e9d662953f6e168583e60bcd6
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes my maintainer handle from `cvengler` to `cve`.

The reason for this is, that I feel more comfortable with this handle and
generally go as `cve` everywhere online, with my GitHub username being the
notable exception, due to `cve` already being taken there.

Unfortunately, I was not aware of this when I created this handle, as I thought
it had to be equal to the GitHub username.
---
 maintainers/maintainer-list.nix      | 2 +-
 pkgs/by-name/ki/kiesel/package.nix   | 2 +-
 pkgs/by-name/op/openbgpd/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2ed390c0edb..65e6b7e9037f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5958,7 +5958,7 @@
     name = "Serg Nesterov";
     keys = [ { fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C"; } ];
   };
-  cvengler = {
+  cve = {
     name = "Clara Engler";
     github = "cvengler";
     githubId = 12272949;
diff --git a/pkgs/by-name/ki/kiesel/package.nix b/pkgs/by-name/ki/kiesel/package.nix
index a946ec6f71bf..83435f260808 100644
--- a/pkgs/by-name/ki/kiesel/package.nix
+++ b/pkgs/by-name/ki/kiesel/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "JavaScript engine written in Zig";
     license = lib.licenses.mit;
     homepage = "https://kiesel.dev";
-    maintainers = with lib.maintainers; [ cvengler ];
+    maintainers = with lib.maintainers; [ cve ];
     platforms = lib.platforms.all;
     mainProgram = "kiesel";
   };
diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
index fa2b1254c90f..959e82d79c53 100644
--- a/pkgs/by-name/op/openbgpd/package.nix
+++ b/pkgs/by-name/op/openbgpd/package.nix
@@ -24,7 +24,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Free implementation of the Border Gateway Protocol, Version 4. It allows ordinary machines to be used as routers exchanging routes with other systems speaking the BGP protocol";
     license = lib.licenses.isc;
     homepage = "http://www.openbgpd.org/";
-    maintainers = with lib.maintainers; [ cvengler ];
+    maintainers = with lib.maintainers; [ cve ];
     platforms = lib.platforms.linux;
   };
 })
