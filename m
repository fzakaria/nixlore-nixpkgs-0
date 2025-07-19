From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kotlin-language-server: add meta.mainProgram
Date: Sat, 19 Jul 2025 12:30:41 +0000
Message-ID: <426657.patch.6514bb84e56f@nixpkgs.nixlore.dev>
In-Reply-To: <426657@nixpkgs.nixlore.dev>
References: <426657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426657/commits/6514bb84e56f8dde0dc87d9d3c4ea06500362799
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/kotlin-language-server/package.nix b/pkgs/by-name/ko/kotlin-language-server/package.nix
index e9bd6b1aecbc..198f233454f3 100644
--- a/pkgs/by-name/ko/kotlin-language-server/package.nix
+++ b/pkgs/by-name/ko/kotlin-language-server/package.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "kotlin-language-server";
   };
 }
