From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable-bin: 1.17.0+20260923gite1227827a -> 1.17.0+20261012git02eb136ad
Date: Wed, 14 Oct 2026 21:06:00 +0000
Message-ID: <574144.patch.e85d2d806447@nixpkgs.nixlore.dev>
In-Reply-To: <574144@nixpkgs.nixlore.dev>
References: <574144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574144/commits/e85d2d8064473611c1de0be26a1849829f249c31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index ec63195bca3f..7bfaec759779 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.0+20260923gite1227827a";
+    version = "1.17.0+20261012git02eb136ad";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-a/iJjN14eZRy+1AKvWk0Fpxri1JJouKqMp4nad8VGkk=";
+      hash = "sha256-6rcZKdb+CVnNV8ItIRKXx6hy2qdMz8tERbTU1I83QEk=";
     };
 
     passthru.updateScript = ./update.sh;
