From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.11.1 -> 2.12.0
Date: Sun, 26 Jul 2026 19:01:25 +0000
Message-ID: <546032.patch.b57a2720e647@nixpkgs.nixlore.dev>
In-Reply-To: <546032@nixpkgs.nixlore.dev>
References: <546032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546032/commits/b57a2720e6470fb5302be15df3b36f8c20e23f15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgpt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index 2bdbd8481e44..71a8770767c0 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tgpt";
-  version = "2.11.1";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FsLJXJBPg9Lz5iOcoIMkcs8zH4hkSWKjlIU0MLjL4k0=";
+    hash = "sha256-bIIWzXdLneXQSwAGIAYv5GaSc9vtFIrOCscCt9qLZWs=";
   };
 
-  vendorHash = "sha256-MV86fp6684lBhFrqYXJCf1OguftncVVb/1wEPgvaOYc=";
+  vendorHash = "sha256-9uQvS6XZ3iEjtF9jygPLPJJwCiWaXzTrkjdANlvll+o=";
 
   buildInputs = [ libx11 ];
 
