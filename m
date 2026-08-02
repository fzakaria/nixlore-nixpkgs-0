From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] binutils_2_38: enable structuredAttrs
Date: Sun, 02 Aug 2026 18:21:14 +0000
Message-ID: <548501.patch.1e5c79f156b5@nixpkgs.nixlore.dev>
In-Reply-To: <548501@nixpkgs.nixlore.dev>
References: <548501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548501/commits/1e5c79f156b594e933a0696d58f607ce8b2f2b32
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/2.38/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/binutils/2.38/default.nix b/pkgs/development/tools/misc/binutils/2.38/default.nix
index 1354fddf50a9..52719f68aa85 100644
--- a/pkgs/development/tools/misc/binutils/2.38/default.nix
+++ b/pkgs/development/tools/misc/binutils/2.38/default.nix
@@ -263,6 +263,8 @@ stdenv.mkDerivation {
     isGNU = true;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools for manipulating binaries (linker, assembler, etc.)";
     longDescription = ''
