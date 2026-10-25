From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bsc: add meta.changelog
Date: Sun, 25 Oct 2026 10:54:44 +0000
Message-ID: <578748.patch.abf25bc1f3c3@nixpkgs.nixlore.dev>
In-Reply-To: <578748@nixpkgs.nixlore.dev>
References: <578748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578748/commits/abf25bc1f3c329f58bd9ac5b12211605e32459b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bs/bsc/package.nix b/pkgs/by-name/bs/bsc/package.nix
index f80392ce6bac..3d29f61f441b 100644
--- a/pkgs/by-name/bs/bsc/package.nix
+++ b/pkgs/by-name/bs/bsc/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "High performance block-sorting data compression library";
+    changelog = "https://github.com/IlyaGrebnov/libbsc/blob/v${finalAttrs.version}/CHANGES";
     homepage = "http://libbsc.com/";
     maintainers = with lib.maintainers; [ sigmanificient ];
     license = lib.licenses.asl20;
