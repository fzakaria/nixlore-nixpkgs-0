From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] helium: linter fixes
Date: Mon, 29 Jun 2026 19:40:19 +0000
Message-ID: <536771.patch.08886a4f9ba0@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/08886a4f9ba0fcd2a831fe92422a748fd29b09b2
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 6711cbb9d5f3..7a0e77b07de7 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -47,4 +47,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ jupiterScope ];
     platforms = [ "x86_64-linux" ];
   };
-}
\ No newline at end of file
+}
