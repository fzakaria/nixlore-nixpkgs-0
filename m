From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: 1.14.0 -> 1.18.0
Date: Fri, 20 Nov 2026 10:10:11 +0000
Message-ID: <590794.patch.15440e1db044@nixpkgs.nixlore.dev>
In-Reply-To: <590794@nixpkgs.nixlore.dev>
References: <590794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590794/commits/15440e1db0441f803a0d5d027328573d97341432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index b2f0ddf469db..071e863661e0 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
-  version = "1.14.0";
+  version = "1.18.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-zjMyhWFyMXNQDtAaVmvXpd6MEjvxDeDGKyT/19xcLIE=";
+    sha256 = "sha256-8YeIVESwSNOzkznEh/nfx6mVwaVJkoERuOTkm9u59Ac=";
   };
 
-  vendorHash = "sha256-XvpGwAD67mqzHZcrhVKD0bGUGgfBRSkaFnoLHPDAQAE=";
+  vendorHash = "sha256-cABsIdsrAYbP7YZtDIMHFaofNgxRerx0dBg7wX9W6cs=";
 
   subPackages = [ "cmd/circleci" ];
 
