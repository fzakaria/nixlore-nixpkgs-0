From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcint: 6.1.3 -> 6.2.0
Date: Sat, 17 Oct 2026 03:50:01 +0000
Message-ID: <575112.patch.144d91586e2a@nixpkgs.nixlore.dev>
In-Reply-To: <575112@nixpkgs.nixlore.dev>
References: <575112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575112/commits/144d91586e2a0deeca6479bf6dc72aee8d638d85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcint/package.nix b/pkgs/by-name/li/libcint/package.nix
index 1875bba32488..ce63f3500904 100644
--- a/pkgs/by-name/li/libcint/package.nix
+++ b/pkgs/by-name/li/libcint/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcint";
-  version = "6.1.3";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "sunqm";
     repo = "libcint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-k9luTarszZAqh33SzPMM3BYj01HT7cfTipt44nSC+2A=";
+    hash = "sha256-hKxylqRFIuSBVm6IkuLEwUmRHcMO0HPzodIILppIaoA=";
   };
 
   postPatch = ''
