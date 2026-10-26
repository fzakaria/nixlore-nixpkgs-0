From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fdk_aac: enable strictDeps
Date: Mon, 26 Oct 2026 22:44:13 +0000
Message-ID: <579424.patch.984121fb8cf5@nixpkgs.nixlore.dev>
In-Reply-To: <579424@nixpkgs.nixlore.dev>
References: <579424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579424/commits/984121fb8cf5de9ba8c00540d3ccfc8212c89ea7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdk_aac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index 105f194ef142..525264218065 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   configureFlags = lib.optional exampleSupport "--enable-example";
