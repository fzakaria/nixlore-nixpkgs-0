From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] phpExtensions.gnupg: use tag instead of rev
Date: Fri, 16 Oct 2026 08:04:43 +0000
Message-ID: <574750.patch.daf5f91d45ec@nixpkgs.nixlore.dev>
In-Reply-To: <574750@nixpkgs.nixlore.dev>
References: <574750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574750/commits/daf5f91d45ecca4a14193bf82f115caa6e5e7726
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/gnupg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
index 2dd6ce523cf5..4843214d7c97 100644
--- a/pkgs/development/php-packages/gnupg/default.nix
+++ b/pkgs/development/php-packages/gnupg/default.nix
@@ -19,7 +19,7 @@ buildPecl {
   src = fetchFromGitHub {
     owner = "php-gnupg";
     repo = "php-gnupg";
-    rev = "gnupg-${version}";
+    tag = "gnupg-${version}";
     fetchSubmodules = true;
     hash = "sha256-g9w0v9qc/Q5qjB9/ekZyheQ1ClIEqMEoBc32nGWhXYA=";
   };
