From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-proxy-virtwl: 0-unstable-2026-07-08 -> 0-unstable-2026-08-22
Date: Mon, 31 Aug 2026 03:20:52 +0000
Message-ID: <558229.patch.8e5f35fe0732@nixpkgs.nixlore.dev>
In-Reply-To: <558229@nixpkgs.nixlore.dev>
References: <558229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558229/commits/8e5f35fe0732fa877d7a34b2d4ecbd70b77e01ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index ba435c2794a6..da06e0ccd952 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2026-07-08";
+  version = "0-unstable-2026-08-22";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = "wayland-proxy-virtwl";
-    rev = "fe4184da90d2fa337b63cecd64b98b386b32f55f";
-    sha256 = "sha256-zl1S9Zj/Mem4sG24NV2HqrwYx0Qnbqk35oisCgJkTSI=";
+    rev = "3d092ebcaaa07ce56c47d05039be2ff8d7721486";
+    sha256 = "sha256-9FB/euTCGaxMF7lVs+KYkH1NiSmpo+TmWiv/waw6KXg=";
   };
 
   minimalOCamlVersion = "5.0";
