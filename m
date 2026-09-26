From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] mailsy: fix homepage
Date: Sat, 26 Sep 2026 10:25:15 +0000
Message-ID: <567137.patch.8a361ff67c68@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/8a361ff67c68cfa45a116fec69b3632fa5702655
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailsy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
index 7bda524ab227..8bcfcc6c822a 100644
--- a/pkgs/by-name/ma/mailsy/package.nix
+++ b/pkgs/by-name/ma/mailsy/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage rec {
   meta = {
     description = "Quickly generate a disposable email straight from terminal";
     mainProgram = "mailsy";
-    homepage = "https://fig.io/manual/mailsy";
+    homepage = "https://github.com/BalliAsghar/Mailsy";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers._404wolf ];
   };
