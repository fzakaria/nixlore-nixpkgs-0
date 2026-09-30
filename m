From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea-dash: 0.3.8 -> 0.3.9
Date: Wed, 30 Sep 2026 19:25:13 +0000
Message-ID: <568768.patch.9aec7e2f4aa5@nixpkgs.nixlore.dev>
In-Reply-To: <568768@nixpkgs.nixlore.dev>
References: <568768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568768/commits/9aec7e2f4aa52f6419da3a5cc23c6b7364ec38ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea-dash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tea-dash/package.nix b/pkgs/by-name/te/tea-dash/package.nix
index 47e0984b7328..d91d1645ca92 100644
--- a/pkgs/by-name/te/tea-dash/package.nix
+++ b/pkgs/by-name/te/tea-dash/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tea-dash";
-  version = "0.3.8";
+  version = "0.3.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gbarany";
     repo = "tea-dash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0MUzkbQzyp1TRZaHnCmIR+1MjBzmqBndaBmVTBMCPGI=";
+    hash = "sha256-g7dQ3WPL1GUzrN/uqWNT0Ud8RE8rkremYQN/5OzWBaQ=";
   };
 
-  vendorHash = "sha256-CNty+TgwujfTguhwIXurtz2ILBnGYonVjgrJOtXO644=";
+  vendorHash = "sha256-gvjy23OFXQoqNAlDgKurEgV/F60wvboPuCK9Wq6wjiU=";
 
   ldflags = [
     "-s"
