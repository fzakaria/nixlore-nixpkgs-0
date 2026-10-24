From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] canaille: remove wtforms override
Date: Sat, 24 Oct 2026 18:33:50 +0000
Message-ID: <578423.patch.6d283b2bf416@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/6d283b2bf416f3dc3d629b4b3ddd2c4eb8e2687c
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canaille/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index b3b5b17d5ebe..b1222080be3b 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -10,12 +10,7 @@
 }:
 
 let
-  python = python3.override {
-    self = python;
-    packageOverrides = _final: prev: {
-      wtforms = prev.wtforms_3_3;
-    };
-  };
+  python = python3;
   version = "0.4.3";
   src = fetchFromGitLab {
     owner = "yaal";
