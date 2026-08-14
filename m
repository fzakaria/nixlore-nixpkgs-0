From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libstemmer: enable strictDeps
Date: Fri, 14 Aug 2026 15:40:33 +0000
Message-ID: <552689.patch.ec0e371d70ed@nixpkgs.nixlore.dev>
In-Reply-To: <552689@nixpkgs.nixlore.dev>
References: <552689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552689/commits/ec0e371d70edb560f79eff0a16cfab696530116d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstemmer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix
index 3a7b471f9e8e..a5373db45339 100644
--- a/pkgs/by-name/li/libstemmer/package.nix
+++ b/pkgs/by-name/li/libstemmer/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ perl ];
 
+  strictDeps = true;
+
   prePatch = ''
     patchShebangs .
   ''
