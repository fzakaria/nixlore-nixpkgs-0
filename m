From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libsepol: enable strictDeps
Date: Sat, 21 Nov 2026 16:25:54 +0000
Message-ID: <591376.patch.87644c2ca654@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376/commits/87644c2ca6540625d1eb6a2bfd3155b0a947fa42
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsepol/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index 42fb94303f6f..318c1a49f685 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ flex ];
 
+  strictDeps = true;
+
   makeFlags = [
     "PREFIX=$(out)"
     "BINDIR=$(bin)/bin"
