From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libb2: convert to sri hash
Date: Fri, 06 Nov 2026 16:28:01 +0000
Message-ID: <584082.patch.78cfdba5d764@nixpkgs.nixlore.dev>
In-Reply-To: <584082@nixpkgs.nixlore.dev>
References: <584082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584082/commits/78cfdba5d764d09354a09f5465439345952a7445
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libb2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libb2/package.nix b/pkgs/by-name/li/libb2/package.nix
index cc41056fe1d0..6f4cbe9da484 100644
--- a/pkgs/by-name/li/libb2/package.nix
+++ b/pkgs/by-name/li/libb2/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BLAKE2";
     repo = "libb2";
     tag = "v${finalAttrs.version}";
-    sha256 = "0qj8aaqvfcavj1vj5asm4pqm03ap7q8x4c2fy83cqggvky0frgya";
+    hash = "sha256-yr/sgJ/7PcwG8k4w0hE+Vw1Q8SVVqyJ3kFsxt7FSSGI=";
   };
 
   nativeBuildInputs = [
