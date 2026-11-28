From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krelay: 0.2.0 -> 0.2.2
Date: Sat, 28 Nov 2026 09:50:59 +0000
Message-ID: <594525.patch.17279d4268b8@nixpkgs.nixlore.dev>
In-Reply-To: <594525@nixpkgs.nixlore.dev>
References: <594525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594525/commits/17279d4268b82ad4224ea42b8ec1a5f76b266424
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/krelay/package.nix b/pkgs/by-name/kr/krelay/package.nix
index 3809394bcd40..e6f1d3605f8e 100644
--- a/pkgs/by-name/kr/krelay/package.nix
+++ b/pkgs/by-name/kr/krelay/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "krelay";
-  version = "0.2.0";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "knight42";
     repo = "krelay";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EFdirFxBsAmXPrk9wEz6x+1T90wDrWnXuxOz2+dNpY0=";
+    hash = "sha256-Fw8IwqQn8UvCOzQ7FwaA888beey8a0wiGWTPCDisjf0=";
   };
 
-  vendorHash = "sha256-IooNsDlXcZt3NLj8CLh1XgxduqalAizSXI6/a71nNlk=";
+  vendorHash = "sha256-55wT7jMZyDJs8FKl23/OIlyQgfiXVhjrOVjeYyVunFI=";
 
   subPackages = [ "cmd/client" ];
 
