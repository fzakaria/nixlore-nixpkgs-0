From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cups-zj-58: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:44:42 +0000
Message-ID: <600711.patch.8403ac457ce9@nixpkgs.nixlore.dev>
In-Reply-To: <600711@nixpkgs.nixlore.dev>
References: <600711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600711/commits/8403ac457ce9966f604e0441721f1c35994136a9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-zj-58/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
index 73d0cd229104..710512c2e255 100644
--- a/pkgs/by-name/cu/cups-zj-58/package.nix
+++ b/pkgs/by-name/cu/cups-zj-58/package.nix
@@ -18,9 +18,13 @@ stdenv.mkDerivation {
     hash = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
+    cups # ppdc
   ];
 
   buildInputs = [ cups ];
