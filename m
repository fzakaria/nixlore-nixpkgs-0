From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-11-16 -> 0-unstable-2026-11-28
Date: Sat, 28 Nov 2026 22:31:23 +0000
Message-ID: <594754.patch.12cc2052d70b@nixpkgs.nixlore.dev>
In-Reply-To: <594754@nixpkgs.nixlore.dev>
References: <594754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594754/commits/12cc2052d70b595b25dd8de5a59a0b082ccaa0c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 708ca8f51cb2..6bdb664e381a 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-11-16";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "27173734feb06fbff961fcd4a6157bcbbb3c43e8";
-    hash = "sha256-Hdjig+v2PSTnn7Ise1MtYpJKsDyHQc5QMx+icurBWXc=";
+    rev = "b4ef2ac2af212632a9e6ca98f81802a346fd6f11";
+    hash = "sha256-XA9kMdfX1YRnXRQa2OgckUFuBVeKea+L55PE1GHbZM8=";
   };
 
-  vendorHash = "sha256-SMiKCc+IY+HE5fAfLZPTCbQwWKPFncR3DokKo1UKN/s=";
+  vendorHash = "sha256-ybPt8ZhbBQ/MGVUc/gnwCEeD0UW4DiXj6LOw5WKprjc=";
 
   ldflags = [
     "-s"
