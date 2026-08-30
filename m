From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftraceFull: 0.19 -> 0.20
Date: Sun, 30 Aug 2026 02:55:50 +0000
Message-ID: <557893.patch.0f0c281c4a63@nixpkgs.nixlore.dev>
In-Reply-To: <557893@nixpkgs.nixlore.dev>
References: <557893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557893/commits/0f0c281c4a639334ee8f37afa25365917107bc71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftrace/package.nix b/pkgs/by-name/uf/uftrace/package.nix
index deb2a8648819..958f14c48803 100644
--- a/pkgs/by-name/uf/uftrace/package.nix
+++ b/pkgs/by-name/uf/uftrace/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftrace";
-  version = "0.19";
+  version = "0.20";
 
   src = fetchFromGitHub {
     owner = "namhyung";
     repo = "uftrace";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-V1eWmLu4iq7CijhxgQa5L4YF08e6HfNOIKkLyZWhj1M=";
+    sha256 = "sha256-4iwb1FQUQy8fFKOPrF6Ts2oOfQofNeMSO+v7G9nxiWo=";
   };
 
   nativeBuildInputs = [
