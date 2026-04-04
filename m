From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vigil: set __structuredAttrs
Date: Sat, 04 Apr 2026 15:13:22 +0000
Message-ID: <506654.patch.48a017c9d588@nixpkgs.nixlore.dev>
In-Reply-To: <506654@nixpkgs.nixlore.dev>
References: <506654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506654/commits/48a017c9d5887a35399bf559948b6c184e5e5f06
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigil/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vigil/package.nix b/pkgs/by-name/vi/vigil/package.nix
index c6b10a259ed7..e7f67041db2f 100644
--- a/pkgs/by-name/vi/vigil/package.nix
+++ b/pkgs/by-name/vi/vigil/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  __structuredAttrs = true;
+
   zigBuildFlags = finalAttrs.zigCheckFlags ++ [
     "-Doptimize=ReleaseSafe"
   ];
