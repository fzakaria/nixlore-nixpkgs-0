From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exim: update meta.changelog
Date: Fri, 21 Aug 2026 00:48:30 +0000
Message-ID: <554879.patch.2fd57bec1fe1@nixpkgs.nixlore.dev>
In-Reply-To: <554879@nixpkgs.nixlore.dev>
References: <554879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554879/commits/2fd57bec1fe170dd4447192dc842ebcb2215b522
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index 1447a1e9309d..8e9baed2139c 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -205,6 +205,6 @@ stdenv.mkDerivation (finalAttrs: {
       helsinki-Jo
       tv
     ];
-    changelog = "https://github.com/Exim/exim/blob/exim-${finalAttrs.version}/doc/doc-txt/ChangeLog";
+    changelog = "https://code.exim.org/exim/exim/releases/tag/exim-${finalAttrs.version}";
   };
 })
