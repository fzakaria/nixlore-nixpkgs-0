From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pahole: set mainProgram
Date: Sun, 30 Aug 2026 14:48:00 +0000
Message-ID: <558069.patch.fbfd25770c57@nixpkgs.nixlore.dev>
In-Reply-To: <558069@nixpkgs.nixlore.dev>
References: <558069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558069/commits/fbfd25770c57f14fd673ca50622c85a0627ee813
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pahole/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pahole/package.nix b/pkgs/by-name/pa/pahole/package.nix
index a18e14e37cb7..ad58df1572a6 100644
--- a/pkgs/by-name/pa/pahole/package.nix
+++ b/pkgs/by-name/pa/pahole/package.nix
@@ -54,5 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       bosu
       martinetd
     ];
+
+    mainProgram = "pahole";
   };
 })
