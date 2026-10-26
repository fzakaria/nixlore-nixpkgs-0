From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable-bin: 1.17.0+20261012git02eb136ad -> 1.17.0+20261026git04cafbb29
Date: Mon, 26 Oct 2026 20:53:27 +0000
Message-ID: <579388.patch.fd286dafa785@nixpkgs.nixlore.dev>
In-Reply-To: <579388@nixpkgs.nixlore.dev>
References: <579388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579388/commits/fd286dafa785ac97ffadc60f91e9e1815fb1f5bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index 7bfaec759779..9c89bf9da81e 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.0+20261012git02eb136ad";
+    version = "1.17.0+20261026git04cafbb29";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-6rcZKdb+CVnNV8ItIRKXx6hy2qdMz8tERbTU1I83QEk=";
+      hash = "sha256-phgMaYgn/MIcxS3cH5L47NsLmb/vWoSBKo6D/U3pdXA=";
     };
 
     passthru.updateScript = ./update.sh;
