From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsass: enable strictDeps
Date: Mon, 16 Nov 2026 13:37:19 +0000
Message-ID: <589019.patch.afc8d56dc48b@nixpkgs.nixlore.dev>
In-Reply-To: <589019@nixpkgs.nixlore.dev>
References: <589019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589019/commits/afc8d56dc48bb1b2ec289c6c98edbde5cd4e65be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsass/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsass/package.nix b/pkgs/by-name/li/libsass/package.nix
index e40a1345d073..bd0d8eeb0b91 100644
--- a/pkgs/by-name/li/libsass/package.nix
+++ b/pkgs/by-name/li/libsass/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   passthru.tests = {
