From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] less: cleanup
Date: Thu, 16 Oct 2025 07:13:25 +0000
Message-ID: <452499.patch.1f2b99bba10f@nixpkgs.nixlore.dev>
In-Reply-To: <452499@nixpkgs.nixlore.dev>
References: <452499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452499/commits/1f2b99bba10fee34d9224bd7a7b17ff6a1b4531b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 4e7484fae410..1b926d1f9d77 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -53,8 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "less";
     maintainers = with lib.maintainers; [
-      # dtzWill is not active
-      dtzWill
+      dtzWill # not active
       mdaniels5757
     ];
     platforms = lib.platforms.unix;
