From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castget: 2.0.1-unstable-2026-02-04 -> rel_2_0_1
Date: Tue, 25 Aug 2026 17:04:22 +0000
Message-ID: <556459.patch.b3e8bbfafc30@nixpkgs.nixlore.dev>
In-Reply-To: <556459@nixpkgs.nixlore.dev>
References: <556459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556459/commits/b3e8bbfafc30148d2c218ec7093c7871d04af8f0
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index ea63f33a8c38..3381b496123f 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "castget";
   # Using unstable version since it doesn't require `ronn`, see:
   # https://github.com/mlj/castget/commit/218734296e2efc53071e0dbd3c4d59930b571aae
-  version = "2.0.1-unstable-2026-02-04";
+  version = "rel_2_0_1";
 
   src = fetchFromGitHub {
     owner = "mlj";
