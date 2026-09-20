From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea-dash: 0.3.7 -> 0.3.8
Date: Sun, 20 Sep 2026 18:47:14 +0000
Message-ID: <565307.patch.1f29d969ef22@nixpkgs.nixlore.dev>
In-Reply-To: <565307@nixpkgs.nixlore.dev>
References: <565307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565307/commits/1f29d969ef2242a79e6914e87280810a4de8cb2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea-dash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tea-dash/package.nix b/pkgs/by-name/te/tea-dash/package.nix
index 5c3304c3f003..47e0984b7328 100644
--- a/pkgs/by-name/te/tea-dash/package.nix
+++ b/pkgs/by-name/te/tea-dash/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tea-dash";
-  version = "0.3.7";
+  version = "0.3.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gbarany";
     repo = "tea-dash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SbbrPWL33PrD02S58c50Gk9xOiu/5pRuccK9vrKViqE=";
+    hash = "sha256-0MUzkbQzyp1TRZaHnCmIR+1MjBzmqBndaBmVTBMCPGI=";
   };
 
-  vendorHash = "sha256-pnZbFXZX34xUUUMCR8zSplbBnwdYfrPDRssHQDcBA6o=";
+  vendorHash = "sha256-CNty+TgwujfTguhwIXurtz2ILBnGYonVjgrJOtXO644=";
 
   ldflags = [
     "-s"
