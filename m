From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pscale: 0.348.0 -> 0.353.0
Date: Tue, 17 Nov 2026 06:07:09 +0000
Message-ID: <589347.patch.d169857214d3@nixpkgs.nixlore.dev>
In-Reply-To: <589347@nixpkgs.nixlore.dev>
References: <589347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589347/commits/d169857214d3715ae5b7c1715af22c39befa3ece
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/pscale/package.nix b/pkgs/by-name/ps/pscale/package.nix
index 60598e1890b7..a15e20d76706 100644
--- a/pkgs/by-name/ps/pscale/package.nix
+++ b/pkgs/by-name/ps/pscale/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pscale";
-  version = "0.348.0";
+  version = "0.353.0";
 
   src = fetchFromGitHub {
     owner = "planetscale";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HNkw13EFAU7R9wXlGZKo3wt5Gpdy8QwwqqVpu1R2az8=";
+    sha256 = "sha256-l+C2OXfGABlMt0yVe02rFFNYNIVTQ+dmexNP/zWFMao=";
   };
 
-  vendorHash = "sha256-OWL5fC8Lb5cieig/DMNhOZjyGYibeSqgMaLp9VjRfNU=";
+  vendorHash = "sha256-w8gg1rZJ7sl/1kLA7App0h3bBKq+Ey4zgWTv2U7tzNs=";
 
   ldflags = [
     "-s"
