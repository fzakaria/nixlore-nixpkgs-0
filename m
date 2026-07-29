From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yay: 12.5.7 -> 13.0.1
Date: Wed, 29 Jul 2026 07:00:59 +0000
Message-ID: <546980.patch.bc5402ba2bc7@nixpkgs.nixlore.dev>
In-Reply-To: <546980@nixpkgs.nixlore.dev>
References: <546980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546980/commits/bc5402ba2bc7e4d345b93903d22d956a471431cc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yay/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
index 2a5bea5bc5d3..b21565452989 100644
--- a/pkgs/by-name/ya/yay/package.nix
+++ b/pkgs/by-name/ya/yay/package.nix
@@ -10,16 +10,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "yay";
-  version = "12.5.7";
+  version = "13.0.1";
 
   src = fetchFromGitHub {
     owner = "Jguer";
     repo = "yay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ampSNPa/PkYM6zEbukToDDmLQ5Bq9gmxwgD3RsnX3vU=";
+    hash = "sha256-Dcd0fcpQaFyA1vGSy+/lrTIgeWMFCWnh/rjB0OzySXo=";
   };
 
-  vendorHash = "sha256-Lkqrtb37bq1uwIZ4PzJdSM7QOZ28JMyDx68huxHHuGg=";
+  vendorHash = "sha256-YOfEl8fFl4s8gV2l5QhTIGf8yX/NufRJb8cxa1YZRXM=";
+
+  subPackages = [ "." ];
 
   nativeBuildInputs = [ installShellFiles ];
 
