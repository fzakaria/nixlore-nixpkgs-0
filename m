From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gd: enable strictDeps
Date: Thu, 12 Nov 2026 17:54:47 +0000
Message-ID: <587283.patch.d8add6cf1493@nixpkgs.nixlore.dev>
In-Reply-To: <587283@nixpkgs.nixlore.dev>
References: <587283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587283/commits/d8add6cf1493a7796100ebc470574716ea890da9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index 022385815411..d12132b2ee33 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxpm
   ];
 
+  strictDeps = true;
+
   outputs = [
     "bin"
     "dev"
