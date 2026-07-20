From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek-grub-theme: unstable-2024-08-11 -> 0-unstable-2025-05-21
Date: Mon, 20 Jul 2026 11:12:28 +0000
Message-ID: <543819.patch.b484fe553ee0@nixpkgs.nixlore.dev>
In-Reply-To: <543819@nixpkgs.nixlore.dev>
References: <543819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543819/commits/b484fe553ee068f44da9865c5f2101cd65559457
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Conform to the version scheme. (#541820)
- Upgrade to newest commit, the older version would have been 0-unstable-2024-08-11.
---
 pkgs/by-name/sl/sleek-grub-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
index e7ae9353fbb4..33db59ef3c61 100644
--- a/pkgs/by-name/sl/sleek-grub-theme/package.nix
+++ b/pkgs/by-name/sl/sleek-grub-theme/package.nix
@@ -15,13 +15,13 @@ assert builtins.elem withStyle [
 
 stdenv.mkDerivation {
   pname = "sleek-grub-theme";
-  version = "unstable-2024-08-11";
+  version = "0-unstable-2025-05-21";
 
   src = fetchFromGitHub {
     owner = "sandesh236";
     repo = "sleek--themes";
-    rev = "0c47e645ccc2d72aa165e9d994f9d09f58de9f6d";
-    hash = "sha256-H4s4CSR8DaH8RT9w40hkguNNcC0U8gHKS2FLt+FApeA=";
+    rev = "e103aa4cd655be6a38dbab37b1911c6ed9ef7765";
+    hash = "sha256-E3DSOZlszBRy2F172L7ZSSsDlkk3n9jGXl4hRWv2WF8=";
   };
 
   installPhase = ''
