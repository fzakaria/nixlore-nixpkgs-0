From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ete-unwrapped: add `meta.platforms`
Date: Mon, 09 Nov 2026 16:41:57 +0000
Message-ID: <585566.patch.67de12e6c836@nixpkgs.nixlore.dev>
In-Reply-To: <585566@nixpkgs.nixlore.dev>
References: <585566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585566/commits/67de12e6c836686089535119a835de54fd2855be
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ete-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/et/ete-unwrapped/package.nix b/pkgs/by-name/et/ete-unwrapped/package.nix
index 1069804cf01d..47de68eee397 100644
--- a/pkgs/by-name/et/ete-unwrapped/package.nix
+++ b/pkgs/by-name/et/ete-unwrapped/package.nix
@@ -82,5 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       ashleyghooper
       drupol
     ];
+    platforms = lib.platforms.linux;
   };
 })
