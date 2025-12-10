From: "Kornelijus Survila" <kornholijo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] foundationdb: add kornholi as maintainer
Date: Wed, 10 Dec 2025 09:12:57 +0000
Message-ID: <469534.patch.c2645bc8a1f9@nixpkgs.nixlore.dev>
In-Reply-To: <469534@nixpkgs.nixlore.dev>
References: <469534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469534/commits/c2645bc8a1f996ca7acaf4f4f4f8aea4d23f8917
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foundationdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index 4e7b7ee201ab..bea37684bd7b 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -171,6 +171,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       thoughtpolice
       lostnet
+      kornholi
     ];
   };
 }
