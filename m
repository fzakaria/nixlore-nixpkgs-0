From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: 0-unstable-2025-10-20 -> 0-unstable-2025-11-30
Date: Sat, 06 Dec 2025 07:16:42 +0000
Message-ID: <468349.patch.e8516f291695@nixpkgs.nixlore.dev>
In-Reply-To: <468349@nixpkgs.nixlore.dev>
References: <468349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468349/commits/e8516f29169527ea474f4023f2cf7827fcc220d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index f12a7636ffbd..7d88e07c1f6b 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2025-10-20";
+  version = "0-unstable-2025-11-30";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "9bc8fecb61d4ad59e46b4dbd003d60ef2d8437a8";
-    hash = "sha256-/nA0U1Ry+xt4F4GC9ymMDFhkiHAqeodv7uUXAaALmdg=";
+    rev = "3309c45c283cbd996e1e05eeddf90c4fa589b90b";
+    hash = "sha256-AtDAzguL71hvgh/xvbBKWmza05n2D5Q+W3YkHQXdup8=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
