From: "axunes" <axunes@axunes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: fix 404 on fix-segfault-on-linux.patch
Date: Mon, 01 Jun 2026 05:05:04 +0000
Message-ID: <526617.patch.ac1552512583@nixpkgs.nixlore.dev>
In-Reply-To: <526617@nixpkgs.nixlore.dev>
References: <526617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526617/commits/ac15525125832cca3bcefb245a951258647397fc
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub now allows the Pull Requests tab to be disabled, so the patch 404ed. This is the corresponding commit.
---
 pkgs/by-name/vc/vcv-rack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index d7dcbe4c22ca..1e0b3171be19 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     (fetchpatch {
       name = "fix-segfault-on-linux.patch";
-      url = "https://github.com/VCVRack/Rack/pull/1944.patch";
+      url = "https://github.com/VCVRack/Rack/commit/9f0eb9a0da8e9d6f1729f823555fdac2135214f0.patch";
       hash = "sha256-dlndyCfCznGDzlWNWrQTgh+FtmsrrL2DVuRE0xCxUck=";
     })
   ];
