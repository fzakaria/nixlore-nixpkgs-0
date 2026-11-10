From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluto: 5.24.3 -> 5.24.5
Date: Tue, 10 Nov 2026 18:22:23 +0000
Message-ID: <586313.patch.524f68df9aa3@nixpkgs.nixlore.dev>
In-Reply-To: <586313@nixpkgs.nixlore.dev>
References: <586313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586313/commits/524f68df9aa3857ad3525607953d8e56436c67f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pluto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/pluto/package.nix b/pkgs/by-name/pl/pluto/package.nix
index 49a88d347db9..4fff775b8615 100644
--- a/pkgs/by-name/pl/pluto/package.nix
+++ b/pkgs/by-name/pl/pluto/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pluto";
-  version = "5.24.3";
+  version = "5.24.5";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "pluto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Zy8iGRKIHbQp22rrSXLbdt41Vebv2c7GvtGR6KkgeY4=";
+    hash = "sha256-mxZxzFonMqdBAkWgZoHIhIGeVrTW2UJiBKKif5tWOGw=";
   };
 
-  vendorHash = "sha256-KCTPNmJlHMJclVpZ2a9aaG3v6y09IxN9kg40EadLAM0=";
+  vendorHash = "sha256-GHgRHYLHTKePzvdsi55RrkUhuifoCmd4QkpQcxMmmNU=";
 
   ldflags = [
     "-w"
