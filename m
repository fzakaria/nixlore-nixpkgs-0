From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xreader: 4.6.9 -> 4.6.10
Date: Thu, 12 Nov 2026 00:58:04 +0000
Message-ID: <586982.patch.0ced568c3f40@nixpkgs.nixlore.dev>
In-Reply-To: <586982@nixpkgs.nixlore.dev>
References: <586982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586982/commits/0ced568c3f403b5c54ce44caec996a4d5d3fc106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index f840b662a5f8..04d9aacc2828 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
-  version = "4.6.9";
+  version = "4.6.10";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
     rev = finalAttrs.version;
-    hash = "sha256-D1ztYrdK9GyuHpq6xX44FsRyBYOr4oH9XAuMCkV8vcs=";
+    hash = "sha256-11dVFMPsz97JLseRKigsCBcPAvLSq9qDaTur0o66c2g=";
   };
 
   nativeBuildInputs = [
