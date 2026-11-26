From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libogg: enable structuredAttrs
Date: Thu, 26 Nov 2026 21:49:50 +0000
Message-ID: <593871.patch.d887eed64684@nixpkgs.nixlore.dev>
In-Reply-To: <593871@nixpkgs.nixlore.dev>
References: <593871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593871/commits/d887eed6468488a7b1dd37f474f29ff4538b0910
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libogg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libogg/package.nix b/pkgs/by-name/li/libogg/package.nix
index 8eadbf85cb30..418f72aef3bf 100644
--- a/pkgs/by-name/li/libogg/package.nix
+++ b/pkgs/by-name/li/libogg/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Media container library to manipulate Ogg files";
     longDescription = ''
