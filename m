From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtprotoproxy: 1.1.1 -> 1.1.2
Date: Tue, 17 Mar 2026 01:48:23 +0000
Message-ID: <500591.patch.f521dce2eb6c@nixpkgs.nixlore.dev>
In-Reply-To: <500591@nixpkgs.nixlore.dev>
References: <500591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500591/commits/f521dce2eb6ca4c047b2b6039c4519cbef49e0b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtprotoproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mtprotoproxy/package.nix b/pkgs/by-name/mt/mtprotoproxy/package.nix
index 75b4d1aa41eb..8fc8194abeba 100644
--- a/pkgs/by-name/mt/mtprotoproxy/package.nix
+++ b/pkgs/by-name/mt/mtprotoproxy/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mtprotoproxy";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "alexbers";
     repo = "mtprotoproxy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tQ6e1Y25V4qAqBvhhKdirSCYzeALfH+PhNtcHTuBurs=";
+    sha256 = "sha256-/T3NtjDHnEOc/90mCp7NF9J+Bvd1YOTknkq73MQ9KxU=";
   };
 
   nativeBuildInputs = with python3Packages; [ wrapPython ];
