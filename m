From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nxdumpclient: add strictDeps and __structuredAttrs
Date: Thu, 23 Apr 2026 20:21:55 +0000
Message-ID: <512900.patch.a7eee90e6d15@nixpkgs.nixlore.dev>
In-Reply-To: <512900@nixpkgs.nixlore.dev>
References: <512900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512900/commits/a7eee90e6d15269df7b1f3f8c1bba2657008e997
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxdumpclient/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nx/nxdumpclient/package.nix b/pkgs/by-name/nx/nxdumpclient/package.nix
index e7681e524fd7..74012b42af1c 100644
--- a/pkgs/by-name/nx/nxdumpclient/package.nix
+++ b/pkgs/by-name/nx/nxdumpclient/package.nix
@@ -17,6 +17,9 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "nxdumpclient";
   version = "1.1.4";
 
