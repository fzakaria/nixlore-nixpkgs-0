From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fscrypt: enable __structuredAttrs
Date: Thu, 22 Jan 2026 02:40:04 +0000
Message-ID: <482520.patch.3eacde45be5a@nixpkgs.nixlore.dev>
In-Reply-To: <482520@nixpkgs.nixlore.dev>
References: <482520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482520/commits/3eacde45be5af5387927f46da46e8b971d51571a
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required by PR checks for the parent commit, which see this as a new
package
---
 pkgs/by-name/fs/fscrypt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fs/fscrypt/package.nix b/pkgs/by-name/fs/fscrypt/package.nix
index 197b68daf3f7..6d75b313a87e 100644
--- a/pkgs/by-name/fs/fscrypt/package.nix
+++ b/pkgs/by-name/fs/fscrypt/package.nix
@@ -25,6 +25,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-lR3qcRSVQjxyBuqHv5warfVVJy5zdomfE0DEJbA/RkQ=";
 
+  __structuredAttrs = true;
   doCheck = false;
 
   nativeBuildInputs = [ gnum4 ];
