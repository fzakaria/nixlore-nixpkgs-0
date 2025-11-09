From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krane: remove kira-bruneau as maintainer
Date: Sun, 09 Nov 2025 20:08:57 +0000
Message-ID: <460139.patch.9d221d1fb4d7@nixpkgs.nixlore.dev>
In-Reply-To: <460139@nixpkgs.nixlore.dev>
References: <460139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460139/commits/9d221d1fb4d783ba3151b886580fd01c8d1850a1
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actively use this package anymore.

I originally packaged it for use at a company that I haven't been
working at for over 2 years now.
---
 pkgs/by-name/kr/krane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/krane/package.nix b/pkgs/by-name/kr/krane/package.nix
index 7b08e8a59083..5a5ddc115557 100644
--- a/pkgs/by-name/kr/krane/package.nix
+++ b/pkgs/by-name/kr/krane/package.nix
@@ -16,6 +16,6 @@ bundlerApp {
     homepage = "https://github.com/Shopify/krane";
     changelog = "https://github.com/Shopify/krane/blob/main/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
+    maintainers = [ ];
   };
 }
