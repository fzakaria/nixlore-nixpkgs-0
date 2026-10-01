From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspector: remove unused arg
Date: Thu, 01 Oct 2026 18:16:31 +0000
Message-ID: <569112.patch.c5fdca0171e1@nixpkgs.nixlore.dev>
In-Reply-To: <569112@nixpkgs.nixlore.dev>
References: <569112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569112/commits/c5fdca0171e12ef9ddc1b6f241c507f4f25db5d8
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/in/inspector/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
index 5b82436086ce..d6bb98b53851 100644
--- a/pkgs/by-name/in/inspector/package.nix
+++ b/pkgs/by-name/in/inspector/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   meson,
   ninja,
