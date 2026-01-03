From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.f3d: set fetchLFS to fix reproducibility
Date: Sat, 03 Jan 2026 09:36:51 +0000
Message-ID: <476540.patch.1c53af485cb3@nixpkgs.nixlore.dev>
In-Reply-To: <476540@nixpkgs.nixlore.dev>
References: <476540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476540/commits/1c53af485cb31d17b4fa7844efc98f30e6546274
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 2c5f0895bd9b..aee95ff8428c 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
     repo = "f3d";
     tag = "v${version}";
     hash = "sha256-nZXz5FiGAcDqTi5hlSH7rq2QazhqYg1IoNDog35dygA=";
+    fetchLFS = true;
   };
 
   nativeBuildInputs = [
