From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] love: fix formatting (add missing newline)
Date: Fri, 26 Sep 2025 09:32:53 +0000
Message-ID: <446288.patch.8ece22fe8c29@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/8ece22fe8c291be04abf73b5093128301d8b661a
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 37dead680ba7..4e652ccea64e 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -139,4 +139,4 @@ stdenv.mkDerivation rec {
     license = licenses.zlib;
     platforms = platforms.unix;
   };
-}
\ No newline at end of file
+}
