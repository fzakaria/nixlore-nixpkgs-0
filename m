From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] helium: linter fixes
Date: Mon, 29 Jun 2026 19:40:21 +0000
Message-ID: <536771.patch.d95a6badfc72@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/d95a6badfc729f160c6661d3c5ad8a46298bf343
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 34827416173b..2bb4b70abe2e 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -44,7 +44,8 @@ in
     maintainers = with lib.maintainers; [ jupiterScope ];
     platforms = [ "x86_64-linux" ];
   };
-}).overrideAttrs (old: {
-  strictDeps = true;
-  __structuredAttrs = true;
-})
+}).overrideAttrs
+  (old: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  })
