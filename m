From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnut: fix invalid unstable version scheme
Date: Mon, 21 Sep 2026 15:06:10 +0000
Message-ID: <565577.patch.f1cf29d23e7b@nixpkgs.nixlore.dev>
In-Reply-To: <565577@nixpkgs.nixlore.dev>
References: <565577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565577/commits/f1cf29d23e7b1158f6124993cf677d5aba2a9487
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libnut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnut/package.nix b/pkgs/by-name/li/libnut/package.nix
index 38684e540dad..0c06e205ac45 100644
--- a/pkgs/by-name/li/libnut/package.nix
+++ b/pkgs/by-name/li/libnut/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnut";
-  version = "unstable-2020-11-06";
+  version = "0-unstable-2020-11-06";
 
   src = fetchgit {
     url = "https://git.ffmpeg.org/nut.git";
