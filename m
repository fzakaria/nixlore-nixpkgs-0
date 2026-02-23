From: "ZStud" <xavierbuben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reef: replace fakeHash with real hashes
Date: Mon, 23 Feb 2026 21:55:33 +0000
Message-ID: <493460.patch.2559b76be186@nixpkgs.nixlore.dev>
In-Reply-To: <493460@nixpkgs.nixlore.dev>
References: <493460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493460/commits/2559b76be1863c4d5a354c9a4a94d1737edfcc77
X-GitHub-Login: ZStud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
index 21a672274863..446cbd5102ac 100644
--- a/pkgs/by-name/re/reef/package.nix
+++ b/pkgs/by-name/re/reef/package.nix
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ZStud";
     repo = "reef";
     tag = "v${finalAttrs.version}";
-    hash = lib.fakeHash;
+    hash = "sha256-ytQ/nLfqdVkdpyVVOzQuVd8Ina0DUQJjLAtMgkn1KLU=";
   };
 
-  cargoHash = lib.fakeHash;
+  cargoHash = "sha256-v/UCabpSt5weUH1+spbQFC4MCOozLXhmN/pEUZCVH84=";
 
   postInstall = ''
     install -Dm644 fish/functions/*.fish -t $out/share/fish/vendor_functions.d/
