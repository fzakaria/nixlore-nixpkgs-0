From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] adslib: enable strictDeps
Date: Fri, 30 Oct 2026 21:15:16 +0000
Message-ID: <581139.patch.52fa680d2fe3@nixpkgs.nixlore.dev>
In-Reply-To: <581139@nixpkgs.nixlore.dev>
References: <581139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581139/commits/52fa680d2fe3830234612ea74051295dde00968c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adslib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index d5ea2a987392..53d6dc6632a0 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Kh8BDioZdwSdATHPgZ7Ar3/E0y3eRRpG/38/2uHZEEQ=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
