From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hci: remove now-unnecessary meta.position
Date: Mon, 09 Mar 2026 20:38:07 +0000
Message-ID: <498346.patch.b948fd86f8aa@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/b948fd86f8aa610f3ca5f9f588bf3fdf1c1f8bcd
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hci/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/hc/hci/package.nix b/pkgs/by-name/hc/hci/package.nix
index 2429e32d1d76..eb068e53bac9 100644
--- a/pkgs/by-name/hc/hci/package.nix
+++ b/pkgs/by-name/hc/hci/package.nix
@@ -56,8 +56,3 @@ let
       );
 in
 pkg
-// {
-  meta = pkg.meta // {
-    position = toString ./package.nix + ":1";
-  };
-}
