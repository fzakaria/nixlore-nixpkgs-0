From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-linkcheck2: add stepbrobd to maintainers
Date: Tue, 30 Jun 2026 15:25:16 +0000
Message-ID: <537096.patch.7ef8f38fb08f@nixpkgs.nixlore.dev>
In-Reply-To: <537096@nixpkgs.nixlore.dev>
References: <537096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537096/commits/7ef8f38fb08f413878649fc9225c1e51361911d8
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-linkcheck2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/mdbook-linkcheck2/package.nix b/pkgs/by-name/md/mdbook-linkcheck2/package.nix
index f9284f9497b5..8a3acf3e211d 100644
--- a/pkgs/by-name/md/mdbook-linkcheck2/package.nix
+++ b/pkgs/by-name/md/mdbook-linkcheck2/package.nix
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       scandiravian
+      stepbrobd
     ];
   };
 })
