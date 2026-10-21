From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa_glu: enable strictDeps
Date: Wed, 21 Oct 2026 22:01:58 +0000
Message-ID: <577049.patch.f7773abb228b@nixpkgs.nixlore.dev>
In-Reply-To: <577049@nixpkgs.nixlore.dev>
References: <577049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577049/commits/f7773abb228b8a1f511d5327098d373d306d22a5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesa_glu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mesa_glu/package.nix b/pkgs/by-name/me/mesa_glu/package.nix
index 4492958821f7..e7d7f82b1ac5 100644
--- a/pkgs/by-name/me/mesa_glu/package.nix
+++ b/pkgs/by-name/me/mesa_glu/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [ libGLX ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
