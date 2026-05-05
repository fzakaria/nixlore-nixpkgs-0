From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcledit: 0.2.17 -> 0.2.18
Date: Tue, 05 May 2026 20:29:39 +0000
Message-ID: <517020.patch.0c847f5eff5e@nixpkgs.nixlore.dev>
In-Reply-To: <517020@nixpkgs.nixlore.dev>
References: <517020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517020/commits/0c847f5eff5e1f57be2cabb9fea0917613b7a71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcledit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcledit/package.nix b/pkgs/by-name/hc/hcledit/package.nix
index 498373a95116..99d8f7944fdf 100644
--- a/pkgs/by-name/hc/hcledit/package.nix
+++ b/pkgs/by-name/hc/hcledit/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hcledit";
-  version = "0.2.17";
+  version = "0.2.18";
 
   src = fetchFromGitHub {
     owner = "minamijoyo";
     repo = "hcledit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4PBEcOK16YXQhrQ6Yrtcb6vTE6h6sSY3Ymuxi+mEUt8=";
+    hash = "sha256-WELq0vHXMR3gRyO6ALyl+FP11sp919Emm0q2RyGYa7Y=";
   };
 
-  vendorHash = "sha256-d1cxzGVBOwNAoOxGanRJas4jocxj6B6k5C1hxZi7/Ak=";
+  vendorHash = "sha256-ThhZKZRODvjB4ityDFTf77XQVwcICkbKhDH2BEf3nz0=";
 
   meta = {
     description = "Command line editor for HCL";
