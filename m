From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lens-desktop: switch to sha512 hashes
Date: Sun, 19 Oct 2025 09:17:46 +0000
Message-ID: <453474.patch.349304b0ca3e@nixpkgs.nixlore.dev>
In-Reply-To: <453474@nixpkgs.nixlore.dev>
References: <453474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453474/commits/349304b0ca3e2541e91b02156549b8420cacb92c
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index b25dde677b53..33e1d08c9596 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -17,15 +17,15 @@ let
   sources = {
     x86_64-linux = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
-      hash = "sha256-8wSJ46njHtC2qhCRNMmVwI/YNs06qoVQn5qkXICACy4=";
+      hash = "sha512-q0vb6sl4XqoNhV83z16TWoqGNLA6J6wAyVmz28cBzzA5O9xSpMDIMiQPwQlgAnbCnCDaWc//HhXMmobaKWAUxA==";
     };
     x86_64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.dmg";
-      hash = "sha256-Je5+MjhedffRyKFjoh1hJedHXDUASvXZKVd1saLwacc=";
+      hash = "sha512-rnbhxhL7pMED4uN7+8iVEY1a65FvweNwDxtbKwRZf9sRMntzFSVxhME9dqQKGIgHVZbGppC20ZAHX9JSG0iPXQ==";
     };
     aarch64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
-      hash = "sha256-jJRlz4l5hMnk/bDvRuSVVuoe2SMQuZdAZ3RnGaUuvhU=";
+      hash = "sha512-FBVF1OtQCGlmMLSOCTMQjwFswV5P7chZEz9WhEIaKwjD/DIA9d4Id9kLsG02KDytOfVjeQFxYrRSpzkLepe6wA==";
     };
   };
 
