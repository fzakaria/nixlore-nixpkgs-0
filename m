From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass: set mainProgram to `Enpass`
Date: Sun, 29 Mar 2026 16:04:52 +0000
Message-ID: <504737.patch.c007473cc364@nixpkgs.nixlore.dev>
In-Reply-To: <504737@nixpkgs.nixlore.dev>
References: <504737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504737/commits/c007473cc3645d9ef8338e343cfa1f12cf7157e5
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index feee30969107..2043123a09a6 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -101,6 +101,7 @@ let
         "i686-linux"
       ];
       maintainers = with lib.maintainers; [ ewok ];
+      mainProgram = "Enpass";
     };
 
     nativeBuildInputs = [ makeWrapper ];
