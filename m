From: "monadix" <arsenijalfeev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: update source hash
Date: Thu, 21 Aug 2025 11:05:27 +0000
Message-ID: <435544.patch.5f16e87c15cb@nixpkgs.nixlore.dev>
In-Reply-To: <435544@nixpkgs.nixlore.dev>
References: <435544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435544/commits/5f16e87c15cb94ba24055a3cddbc0723bf91dda1
X-GitHub-Login: monadix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 7300e0a4079c..fd56654db677 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -25,7 +25,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "c3lang";
     repo = "c3c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LIwav9ZvNRn4tGh+MGEhimSIKROU3H+R1pc3oyGDb18=";
+    hash = "sha256-4bV8KI1NgyxNIt/BIQLcnnuzKmAqpru6l8LAAB2hBnA=";
   };
 
   cmakeBuildType = if debug then "Debug" else "Release";
