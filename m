From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nickel: bump nix_2_31 -> nix_2_34
Date: Wed, 14 Oct 2026 13:19:24 +0000
Message-ID: <574009.patch.6fcabf49242a@nixpkgs.nixlore.dev>
In-Reply-To: <574009@nixpkgs.nixlore.dev>
References: <574009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574009/commits/6fcabf49242a988d72febb9102f65763474d6a51
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index f868367f835d..24c86d39b2a1 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = lib.optionals enableNixImport [
-    nixVersions.nix_2_31
+    nixVersions.nix_2_34
     boost
   ];
 
