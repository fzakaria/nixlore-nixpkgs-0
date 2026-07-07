From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrangler: add yuannan as maintainer
Date: Tue, 07 Jul 2026 03:55:34 +0000
Message-ID: <539141.patch.957fd2056326@nixpkgs.nixlore.dev>
In-Reply-To: <539141@nixpkgs.nixlore.dev>
References: <539141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539141/commits/957fd205632676ca51916049d23eac84eb07ae72
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index fb5b2fb2195b..d292e638236d 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       dezren39
       ryand56
       ezrizhu
+      yuannan
     ];
     mainProgram = "wrangler";
     # Tunneling and other parts of wrangler, which require workerd won't run on
