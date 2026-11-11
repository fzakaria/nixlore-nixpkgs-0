From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-helpers: 0.9.12 -> 0.9.13
Date: Wed, 11 Nov 2026 03:02:19 +0000
Message-ID: <586534.patch.7254673ca0b0@nixpkgs.nixlore.dev>
In-Reply-To: <586534@nixpkgs.nixlore.dev>
References: <586534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586534/commits/7254673ca0b0107d17e8b2f59afdcd24bbfffa92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-helpers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-helpers/package.nix b/pkgs/by-name/do/docker-credential-helpers/package.nix
index 6b7da1b66779..b97a34f91580 100644
--- a/pkgs/by-name/do/docker-credential-helpers/package.nix
+++ b/pkgs/by-name/do/docker-credential-helpers/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule rec {
   pname = "docker-credential-helpers";
-  version = "0.9.12";
+  version = "0.9.13";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule rec {
     owner = "docker";
     repo = "docker-credential-helpers";
     tag = "v${version}";
-    hash = "sha256-s0tsJz0hTO+uqNEVp4Itr7THWrBK/6swn1I5GQskp+Q=";
+    hash = "sha256-gmcxw09M/0PblXNDbmcYTJ24kyBNvWfq96ZFhReA2eA=";
   };
 
   vendorHash = null;
