From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] love: add CMake policy version minimum to fix compatibility
Date: Fri, 17 Oct 2025 16:56:14 +0000
Message-ID: <452982.patch.0188ba50883a@nixpkgs.nixlore.dev>
In-Reply-To: <452982@nixpkgs.nixlore.dev>
References: <452982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452982/commits/0188ba50883a5c0723451a87ea3c77d563ae9332
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 272852f08895..ecb230122d24 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DLIBLOVE_USE_SYSTEM_ZLIB=ON"
     "-DLIBLOVE_USE_SYSTEM_LIBPNG=ON"
     "-DLIBLOVE_USE_SYSTEM_LIBJPEG=ON"
