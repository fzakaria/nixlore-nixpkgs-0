From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mptcpd: 0.13 -> 0.14
Date: Fri, 19 Dec 2025 19:39:41 +0000
Message-ID: <472490.patch.02d2418f2a19@nixpkgs.nixlore.dev>
In-Reply-To: <472490@nixpkgs.nixlore.dev>
References: <472490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472490/commits/02d2418f2a19daa1fe72d5a37b1f2f44a3084f05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mptcpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
index eee2d99f7ad9..2c6abd7f0406 100644
--- a/pkgs/by-name/mp/mptcpd/package.nix
+++ b/pkgs/by-name/mp/mptcpd/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mptcpd";
-  version = "0.13";
+  version = "0.14";
 
   src = fetchFromGitHub {
     owner = "multipath-tcp";
     repo = "mptcpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gPXtYmCLJ8eL6VfCi3kpDA7lNn38WB6J4FXefdu2D7M=";
+    hash = "sha256-AjgdF+52FyxjKJaoUnPaBDc6eWgY4wHGGXyYh/T/yJs=";
   };
 
   outputs = [
