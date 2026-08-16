From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mptcpd: 0.13 -> 0.14
Date: Sun, 16 Aug 2026 12:57:13 +0000
Message-ID: <553310.patch.2fb6ac3c98e6@nixpkgs.nixlore.dev>
In-Reply-To: <553310@nixpkgs.nixlore.dev>
References: <553310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553310/commits/2fb6ac3c98e6e54137e1db564211547fe8cde03d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mptcpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
index 83177c4566e7..518f375c185c 100644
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
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gPXtYmCLJ8eL6VfCi3kpDA7lNn38WB6J4FXefdu2D7M=";
+    hash = "sha256-AjgdF+52FyxjKJaoUnPaBDc6eWgY4wHGGXyYh/T/yJs=";
   };
 
   outputs = [
