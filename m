From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] less: add yiyu as maintainer
Date: Thu, 16 Oct 2025 07:13:26 +0000
Message-ID: <452499.patch.54f08ec4dc0e@nixpkgs.nixlore.dev>
In-Reply-To: <452499@nixpkgs.nixlore.dev>
References: <452499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452499/commits/54f08ec4dc0eccafc9671f60b18921443e0c84ef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 1b926d1f9d77..a6283d9de9fa 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       dtzWill # not active
       mdaniels5757
+      yiyu
     ];
     platforms = lib.platforms.unix;
   };
