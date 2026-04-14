From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcoap: 4.3.5a -> 4.3.5b
Date: Tue, 14 Apr 2026 13:12:54 +0000
Message-ID: <509966.patch.7aed0ebbc1fc@nixpkgs.nixlore.dev>
In-Reply-To: <509966@nixpkgs.nixlore.dev>
References: <509966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509966/commits/7aed0ebbc1fc47cb2459b4dab1ca5e84fba0f429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcoap/package.nix b/pkgs/by-name/li/libcoap/package.nix
index 42f6f9aa811e..f6bfbbcc92d3 100644
--- a/pkgs/by-name/li/libcoap/package.nix
+++ b/pkgs/by-name/li/libcoap/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcoap";
-  version = "4.3.5a";
+  version = "4.3.5b";
   src = fetchFromGitHub {
     repo = "libcoap";
     owner = "obgm";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-mLVGIG2JkWMlnZOlLxFTZVGM0nF6q2PKJoEo0s4Vq54=";
+    hash = "sha256-QPRyySqUu3ZYcuhoJ7g49di66ZhVqYJacDP3wJgDEtY=";
   };
   nativeBuildInputs = [
     automake
