From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gilt-rs: set 'meta.mainProgram'
Date: Mon, 07 Sep 2026 10:05:14 +0000
Message-ID: <560823.patch.316380754fe1@nixpkgs.nixlore.dev>
In-Reply-To: <560823@nixpkgs.nixlore.dev>
References: <560823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560823/commits/316380754fe100b3b423b0a065e723f15be387e0
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gilt-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gilt-rs/package.nix b/pkgs/by-name/gi/gilt-rs/package.nix
index bd6d74053f5d..b113d75cd0df 100644
--- a/pkgs/by-name/gi/gilt-rs/package.nix
+++ b/pkgs/by-name/gi/gilt-rs/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tool for calculating which UK Gilt will give the best return if held to maturity";
     homepage = "https://github.com/simonhollingshead/gilt-rs";
     license = lib.licenses.mit;
+    mainProgram = "gilt";
     maintainers = with lib.maintainers; [ ambroisie ];
   };
 })
