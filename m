From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnadd: restrict to linux platform
Date: Fri, 18 Sep 2026 13:17:46 +0000
Message-ID: <564590.patch.e54a41f61d84@nixpkgs.nixlore.dev>
In-Reply-To: <564590@nixpkgs.nixlore.dev>
References: <564590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564590/commits/e54a41f61d84b28ab57002734c1502b9e1e24383
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnadd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dnadd/package.nix b/pkgs/by-name/dn/dnadd/package.nix
index acf61ac35d53..699e95ea8486 100644
--- a/pkgs/by-name/dn/dnadd/package.nix
+++ b/pkgs/by-name/dn/dnadd/package.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dnadd";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ joelancaster ];
+    platforms = lib.platforms.linux;
   };
 })
