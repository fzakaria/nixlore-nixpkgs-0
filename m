From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: add johnrichardrinehart as maintainer
Date: Mon, 07 Sep 2026 21:03:31 +0000
Message-ID: <561032.patch.3ccf4d7d046d@nixpkgs.nixlore.dev>
In-Reply-To: <561032@nixpkgs.nixlore.dev>
References: <561032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561032/commits/3ccf4d7d046d2c6ffe915f4fb09b106e4f6433ea
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index aa0c40ef7d60..272a4e1a89f9 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.cc-by-30
     ];
     maintainers = with lib.maintainers; [
+      johnrichardrinehart
       veprbl
       wegank
     ];
