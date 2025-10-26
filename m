From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] surge-XT: add mrtnvgr to maintainers
Date: Sun, 26 Oct 2025 16:00:43 +0000
Message-ID: <455919.patch.8d9b570065f0@nixpkgs.nixlore.dev>
In-Reply-To: <455919@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919/commits/8d9b570065f021c4f3ec71458168ac28b67bde17
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-XT/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index d490517f1f12..f4f36c8c1e67 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       magnetophon
       orivej
+      mrtnvgr
     ];
   };
 }
