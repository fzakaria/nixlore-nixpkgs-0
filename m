From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfix: add novalkun to maintainers
Date: Tue, 15 Sep 2026 13:38:08 +0000
Message-ID: <563586.patch.41ef9b936b84@nixpkgs.nixlore.dev>
In-Reply-To: <563586@nixpkgs.nixlore.dev>
References: <563586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563586/commits/41ef9b936b84ccc599314dde5f3a2a38977483f6
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdfix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nerdfix/package.nix b/pkgs/by-name/ne/nerdfix/package.nix
index 917e42368617..9b063ed11c02 100644
--- a/pkgs/by-name/ne/nerdfix/package.nix
+++ b/pkgs/by-name/ne/nerdfix/package.nix
@@ -26,6 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
   };
 })
