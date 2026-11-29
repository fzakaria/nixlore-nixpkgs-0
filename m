From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpls: 0.23.0 -> 0.24.0
Date: Sun, 29 Nov 2026 16:08:36 +0000
Message-ID: <595102.patch.b8b3780695e1@nixpkgs.nixlore.dev>
In-Reply-To: <595102@nixpkgs.nixlore.dev>
References: <595102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595102/commits/b8b3780695e10095bd96e8d7b26892882eb9458f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpls/package.nix b/pkgs/by-name/mp/mpls/package.nix
index 2e46c0b6bbaa..2ff779ef44cc 100644
--- a/pkgs/by-name/mp/mpls/package.nix
+++ b/pkgs/by-name/mp/mpls/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mpls";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "mhersson";
     repo = "mpls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3rXBQ1gvN2gesoFoQf0n/bnNG3/b94Y/jeTZDiXL+h4=";
+    hash = "sha256-U6e5pV5qW+ECi41JF3rqTxVIKsMT++t8DLk1uJYsf0A=";
   };
 
-  vendorHash = "sha256-NGcl9KgdUPwWotAhRNlULF+RQXgQ2mdFctZLfGTiRkQ=";
+  vendorHash = "sha256-frAPn093fzsKuGeRwyTYkA7c97VI6pcnbC0eHomKhqc=";
 
   ldflags = [
     "-s"
