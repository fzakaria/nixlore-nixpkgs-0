From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] mailsy: fix homepage
Date: Sun, 20 Sep 2026 03:08:44 +0000
Message-ID: <565116.patch.d3b281131e7f@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/d3b281131e7f92832bc8a1b23d3ff04884ba0882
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
