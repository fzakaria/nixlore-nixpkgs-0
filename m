From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: remove maintainer emmanuelrosa
Date: Mon, 03 Nov 2025 14:06:28 +0000
Message-ID: <458112.patch.d03e33e7a4a3@nixpkgs.nixlore.dev>
In-Reply-To: <458112@nixpkgs.nixlore.dev>
References: <458112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458112/commits/d03e33e7a4a320cd055f4274f7aceeb32e62d54a
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparrow/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 10d0ad29f679..2533b628abe7 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -301,7 +301,6 @@ stdenvNoCC.mkDerivation rec {
     ];
     license = licenses.asl20;
     maintainers = with maintainers; [
-      emmanuelrosa
       msgilligan
       _1000101
     ];
