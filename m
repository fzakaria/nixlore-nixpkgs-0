From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-typify: add iamanaws as maintainer
Date: Fri, 01 May 2026 01:06:47 +0000
Message-ID: <515257.patch.7b385747bb72@nixpkgs.nixlore.dev>
In-Reply-To: <515257@nixpkgs.nixlore.dev>
References: <515257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515257/commits/7b385747bb72fbe7bd4078ac3432099ea9eade5c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-typify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index e9b84a88192e..94ba952b5786 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -53,6 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-typify";
     homepage = "https://github.com/oxidecomputer/typify";
     license = with lib.licenses; [ asl20 ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
 })
