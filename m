From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-dns: 3.5.5 -> 3.5.6
Date: Mon, 20 Jul 2026 18:30:05 +0000
Message-ID: <543932.patch.2eee74e79032@nixpkgs.nixlore.dev>
In-Reply-To: <543932@nixpkgs.nixlore.dev>
References: <543932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543932/commits/2eee74e790327661eff3db8450ada640d313d49a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug-fix release with a security fix for ACL evaluation.
https://gitlab.nic.cz/knot/knot-dns/-/releases/v3.5.6
https://lists.nic.cz/hyperkitty/list/knot-dns-users@lists.nic.cz/thread/ONBP3THCXE2QJBOHLM7U2OUR6BIHML7J/

(cherry picked from commit 130a91aba6ce4631307662b0c80cc4ce15145ab0)
---
 pkgs/by-name/kn/knot-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index 76486a655421..c3c7743e0aa2 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "knot-dns";
-  version = "3.5.5";
+  version = "3.5.6";
 
   src = fetchurl {
     url = "https://secure.nic.cz/files/knot-dns/knot-${finalAttrs.version}.tar.xz";
-    sha256 = "38502c1472247c955aa3329bb5722e61ca765b833e3497d71f891ebf8e77fa04";
+    sha256 = "8e2dde44c97f8a63ec5e6c11db26099acd5341286af5b6be900b62ccade68898";
   };
 
   outputs = [
