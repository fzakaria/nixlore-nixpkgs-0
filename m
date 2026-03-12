From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbc: 2.10.12 -> 2.10.13
Date: Thu, 12 Mar 2026 15:27:59 +0000
Message-ID: <499285.patch.f8f5c11f3174@nixpkgs.nixlore.dev>
In-Reply-To: <499285@nixpkgs.nixlore.dev>
References: <499285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499285/commits/f8f5c11f3174b3f816f727c613e073c95808bef5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbc/package.nix b/pkgs/by-name/cb/cbc/package.nix
index f50429737041..d2cbd1d2bf93 100644
--- a/pkgs/by-name/cb/cbc/package.nix
+++ b/pkgs/by-name/cb/cbc/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cbc";
-  version = "2.10.12";
+  version = "2.10.13";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Cbc";
     tag = "releases/${finalAttrs.version}";
-    sha256 = "sha256-0Sz4/7CRKrArIUy/XxGIP7WMmICqDJ0VxZo62thChYQ=";
+    sha256 = "sha256-/tGKB4axpnnG7MTYfYinUTtIzaEc2G7TNFuSfx6M9t0=";
   };
 
   # or-tools has a hard dependency on Cbc static libraries, so we build both
