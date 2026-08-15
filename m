From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytdownloader: add Holiu618 to maintainers
Date: Sat, 15 Aug 2026 09:43:48 +0000
Message-ID: <552928.patch.7da5634b4d5c@nixpkgs.nixlore.dev>
In-Reply-To: <552928@nixpkgs.nixlore.dev>
References: <552928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552928/commits/7da5634b4d5cfa1c9e887d71f7b70bf76e5d0471
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index ca193fa12def..7725aae9d0bc 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -79,7 +79,7 @@ buildNpmPackage rec {
     description = "Modern GUI video and audio downloader";
     homepage = "https://github.com/aandrew-me/ytDownloader";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Holiu618 ];
     platforms = lib.platforms.all;
     mainProgram = "ytdownloader";
   };
