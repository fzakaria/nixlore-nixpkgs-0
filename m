From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nasm: enable structuredAttrs
Date: Tue, 27 Oct 2026 11:55:51 +0000
Message-ID: <579632.patch.8e778a5848e4@nixpkgs.nixlore.dev>
In-Reply-To: <579632@nixpkgs.nixlore.dev>
References: <579632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579632/commits/8e778a5848e4ec76b7def027fb6b49d653825e74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/nasm/package.nix b/pkgs/by-name/na/nasm/package.nix
index 2dde8b2edcd9..e8f3ec4ec9ce 100644
--- a/pkgs/by-name/na/nasm/package.nix
+++ b/pkgs/by-name/na/nasm/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     ignoredVersions = "rc.*";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.nasm.us/";
     description = "80x86 and x86-64 assembler designed for portability and modularity";
