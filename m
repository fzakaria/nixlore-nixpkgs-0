From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] catch2_3: enable strictDeps
Date: Mon, 16 Nov 2026 17:57:41 +0000
Message-ID: <589110.patch.0544ab861221@nixpkgs.nixlore.dev>
In-Reply-To: <589110@nixpkgs.nixlore.dev>
References: <589110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589110/commits/0544ab861221d2d129fd96df9de578b8059023e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2_3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index dd996acbacb6..9310756ed5ab 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  strictDeps = true;
+
   hardeningDisable = [ "trivialautovarinit" ];
 
   cmakeFlags = [
