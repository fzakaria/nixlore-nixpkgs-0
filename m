From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleini: 4.27 -> 4.28
Date: Sat, 28 Nov 2026 23:14:19 +0000
Message-ID: <594777.patch.9ae6883fed06@nixpkgs.nixlore.dev>
In-Reply-To: <594777@nixpkgs.nixlore.dev>
References: <594777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594777/commits/9ae6883fed061be950ce4ecf4ee8516534c7421f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleini/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleini/package.nix b/pkgs/by-name/si/simpleini/package.nix
index ab205031de92..138ebe474e3f 100644
--- a/pkgs/by-name/si/simpleini/package.nix
+++ b/pkgs/by-name/si/simpleini/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simpleini";
-  version = "4.27";
+  version = "4.28";
 
   src = fetchFromGitHub {
     name = "simpleini-sources-${finalAttrs.version}";
     owner = "brofield";
     repo = "simpleini";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNCrcz0onMoM+2kG+74i6VaMkQq5b8VtfRRv2seDplY=";
+    hash = "sha256-oLJ7OGXbogySLXDUsaT8T/H47BgNTIb/XdgPZwlBwCk=";
   };
 
   nativeBuildInputs = [
