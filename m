From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] surge-xt: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:17:43 +0000
Message-ID: <600695.patch.3123338df5f1@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695/commits/3123338df5f1d4cb34a177eb5ad5ba08abf434f2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-xt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
index 79f7fe5db87f..62129bd7cfd0 100644
--- a/pkgs/by-name/su/surge-xt/package.nix
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
       'cmake_minimum_required(VERSION 4.0)'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
