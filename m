From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nheko: add rebmit to maintainers
Date: Mon, 29 Sep 2025 15:58:58 +0000
Message-ID: <447212.patch.158dc4d7a33b@nixpkgs.nixlore.dev>
In-Reply-To: <447212@nixpkgs.nixlore.dev>
References: <447212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447212/commits/158dc4d7a33b0a6bfa44bf339e6ae766d09a0684
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nheko/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 105644a2b429..c48c23697788 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       ekleog
       fpletz
+      rebmit
       rnhmjoj
     ];
     platforms = platforms.all;
