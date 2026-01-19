From: "Egor Konovalov" <73017521+egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/by-name/an/anki/package.nix
Date: Mon, 19 Jan 2026 08:37:51 +0000
Message-ID: <481574.patch.f82334001c88@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/f82334001c88e1f806d49323e81d7fa7a94ad9e5
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: June Stepp <git@junestepp.me>
---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 620ce99fde87..6e8329aaeda0 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -147,6 +147,7 @@ python3Packages.buildPythonApplication rec {
     imagemagick
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin swift
+  # Needed for when Qt uses a system's GTK file picker.
   ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;
 
   buildInputs = [
