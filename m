From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openntpd: 6.8p1 -> 7.9p1
Date: Mon, 06 Jul 2026 03:02:37 +0000
Message-ID: <538852.patch.5aa970298730@nixpkgs.nixlore.dev>
In-Reply-To: <538852@nixpkgs.nixlore.dev>
References: <538852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538852/commits/5aa970298730491826e16db4527b22a84a54b9e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openntpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openntpd/package.nix b/pkgs/by-name/op/openntpd/package.nix
index 0a455b3054aa..80d9a2576660 100644
--- a/pkgs/by-name/op/openntpd/package.nix
+++ b/pkgs/by-name/op/openntpd/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openntpd";
-  version = "6.8p1";
+  version = "7.9p1";
 
   src = fetchurl {
     url = "mirror://openbsd/OpenNTPD/openntpd-${finalAttrs.version}.tar.gz";
-    sha256 = "0ijsylc7a4jlpxsqa0jq1w1c7333id8pcakzl7a5749ria1xp0l5";
+    sha256 = "sha256-CR7rP041jijDqy6lj5PXoLV1iiDXyKBBjhYumywnrdw=";
   };
 
   postPatch = ''
