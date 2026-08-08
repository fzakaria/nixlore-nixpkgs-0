From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] weblate: pin django at 6.0.x
Date: Sat, 08 Aug 2026 22:40:18 +0000
Message-ID: <550626.patch.b91eccd4a317@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/b91eccd4a31730f5112b7c8c0307ab91de06898e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index fd826bca0ec9..4c4efe191349 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -28,7 +28,7 @@ let
   python = python3.override {
     self = python;
     packageOverrides = _final: prev: {
-      django = prev.django_6;
+      django = prev.django_6_0;
     };
   };
   python3Packages = python.pkgs;
