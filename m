From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vatprism: fix fetchedMavenDeps hash
Date: Tue, 30 Dec 2025 23:57:15 +0000
Message-ID: <475443.patch.9fb42f4084f7@nixpkgs.nixlore.dev>
In-Reply-To: <475443@nixpkgs.nixlore.dev>
References: <475443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475443/commits/9fb42f4084f7893c33d0f4c3e0212ae670a47a29
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-QH14GJ8JUYuu5XWnSKPYsamFeP0o+5Sobl+a0FUOIzs= -> sha256-LoOiLisqc99gIGClpVe8tq5/2prmyyOzLDkpmuSgwVo=
---
 pkgs/by-name/va/vatprism/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 1f4c5b07b545..fa5f38169374 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -73,7 +73,7 @@ maven.buildMavenPackage rec {
     if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) then
       "sha256-gerjxTj8UQEVthMO3unWPEG7SPseMt5JPPureC/wUsw="
     else
-      "sha256-QH14GJ8JUYuu5XWnSKPYsamFeP0o+5Sobl+a0FUOIzs=";
+      "sha256-LoOiLisqc99gIGClpVe8tq5/2prmyyOzLDkpmuSgwVo=";
 
   installPhase = ''
     runHook preInstall
