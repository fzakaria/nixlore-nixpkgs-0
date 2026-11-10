From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcint: 6.2.0 -> 6.2.1
Date: Tue, 10 Nov 2026 06:32:13 +0000
Message-ID: <585940.patch.08cb5e666c7a@nixpkgs.nixlore.dev>
In-Reply-To: <585940@nixpkgs.nixlore.dev>
References: <585940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585940/commits/08cb5e666c7a8eb520e0de13259933d322a3c824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcint/package.nix b/pkgs/by-name/li/libcint/package.nix
index ce63f3500904..0ceb6f40754b 100644
--- a/pkgs/by-name/li/libcint/package.nix
+++ b/pkgs/by-name/li/libcint/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcint";
-  version = "6.2.0";
+  version = "6.2.1";
 
   src = fetchFromGitHub {
     owner = "sunqm";
     repo = "libcint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hKxylqRFIuSBVm6IkuLEwUmRHcMO0HPzodIILppIaoA=";
+    hash = "sha256-Ujvqtow3lkEIIS0IqEjvA97ht0c9XnhPRK9VF+jH7z4=";
   };
 
   postPatch = ''
