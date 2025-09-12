From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ovn: remove explicit gnused check dependency
Date: Fri, 12 Sep 2025 02:25:57 +0000
Message-ID: <442257.patch.3fdb462a11c7@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/3fdb462a11c7a34f885ef7081898f4e31a1d9fd9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's part of stdenv.
---
 pkgs/by-name/ov/ovn/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index bf08bb388996..f75291ab4fe0 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  gnused,
   libbpf,
   libcap_ng,
   nix-update-script,
@@ -78,7 +77,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   nativeCheckInputs = [
-    gnused
     procps
   ];
 
