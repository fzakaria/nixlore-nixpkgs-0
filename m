From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcoap: 4.3.5 -> 4.3.5a
Date: Fri, 28 Nov 2025 03:35:33 +0000
Message-ID: <465809.patch.246dc8d1bbe5@nixpkgs.nixlore.dev>
In-Reply-To: <465809@nixpkgs.nixlore.dev>
References: <465809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465809/commits/246dc8d1bbe58c97ffe7175377a3cbe6632d0470
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcoap/package.nix b/pkgs/by-name/li/libcoap/package.nix
index 239ef8516a7f..f8c4c44715e5 100644
--- a/pkgs/by-name/li/libcoap/package.nix
+++ b/pkgs/by-name/li/libcoap/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "libcoap";
-  version = "4.3.5";
+  version = "4.3.5a";
   src = fetchFromGitHub {
     repo = "libcoap";
     owner = "obgm";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-QNrsR6VarZ2favvTZ9pMhVafwF2fOjYLKcyNqZyUl6s=";
+    hash = "sha256-mLVGIG2JkWMlnZOlLxFTZVGM0nF6q2PKJoEo0s4Vq54=";
   };
   nativeBuildInputs = [
     automake
