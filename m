From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftrace: 0.18.1 -> 0.19
Date: Mon, 02 Mar 2026 08:27:44 +0000
Message-ID: <495744.patch.687a986500ea@nixpkgs.nixlore.dev>
In-Reply-To: <495744@nixpkgs.nixlore.dev>
References: <495744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495744/commits/687a986500ea1ef660562f80ec85e3ecd382e0d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftrace/package.nix b/pkgs/by-name/uf/uftrace/package.nix
index 9afca56147e3..deb2a8648819 100644
--- a/pkgs/by-name/uf/uftrace/package.nix
+++ b/pkgs/by-name/uf/uftrace/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftrace";
-  version = "0.18.1";
+  version = "0.19";
 
   src = fetchFromGitHub {
     owner = "namhyung";
     repo = "uftrace";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9fVBV23gVN1kSkdqBlWV0oEIj6ew6yVO4edUTTHV5H0=";
+    sha256 = "sha256-V1eWmLu4iq7CijhxgQa5L4YF08e6HfNOIKkLyZWhj1M=";
   };
 
   nativeBuildInputs = [
