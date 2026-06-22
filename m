From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry-fetcher: remove yuka from maintainers
Date: Mon, 22 Jun 2026 14:00:37 +0000
Message-ID: <534258.patch.d97a5a0742d2@nixpkgs.nixlore.dev>
In-Reply-To: <534258@nixpkgs.nixlore.dev>
References: <534258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534258/commits/d97a5a0742d27ad9d4802ad22f0757a6f95262df
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done enough
---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index dc24e4e18552..4edc9469e777 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -44,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "yarn-berry-fetcher";
     maintainers = with lib.maintainers; [
-      yuka
       flokli
     ];
   };
