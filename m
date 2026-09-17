From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uni: 2.9.0 -> 2.10.0
Date: Thu, 17 Sep 2026 12:45:49 +0000
Message-ID: <564202.patch.9bc1aa871e2c@nixpkgs.nixlore.dev>
In-Reply-To: <564202@nixpkgs.nixlore.dev>
References: <564202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564202/commits/9bc1aa871e2cf7c5e777a414cef932b2d5e55867
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/uni/package.nix b/pkgs/by-name/un/uni/package.nix
index 3d1cfd790047..539763b590ea 100644
--- a/pkgs/by-name/un/uni/package.nix
+++ b/pkgs/by-name/un/uni/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "uni";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "arp242";
     repo = "uni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+n+QExNCk5QsavO0Kj/e12v4xFJDnXprJGjyk2i/ioY=";
+    hash = "sha256-j7uqxXDFCBbLLOVGKlUEsDdryGkZ6n08E4jZgWtCwJs=";
   };
 
-  vendorHash = "sha256-8nl7iFMmoGuC3pEVi6HqXdwFCKvCDi3DMwRQFjfBC7Y=";
+  vendorHash = "sha256-Jox5uuQactffBJDDxhlCWKzPh0fKL7bLh22ARJBgSII=";
 
   ldflags = [
     "-s"
