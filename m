From: "Victor B." <contact@itsvic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: remove itsvic-dev from maintainers
Date: Fri, 20 Feb 2026 18:50:29 +0000
Message-ID: <492551.patch.e308e0022d06@nixpkgs.nixlore.dev>
In-Reply-To: <492551@nixpkgs.nixlore.dev>
References: <492551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492551/commits/e308e0022d06a5e44116c2f2c0970f059e63f8b2
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use this program, I haven't maintained it in a long while,
and I would rather not associate myself with the Cider project anymore
in any capacity.
---
 pkgs/by-name/ci/cider-2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 88f6e1e16a4d..90c81aecc8b1 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -99,7 +99,6 @@ stdenv.mkDerivation rec {
     mainProgram = "cider-2";
     maintainers = with lib.maintainers; [
       amadejkastelic
-      itsvic-dev
       l0r3v
     ];
     platforms = [ "x86_64-linux" ];
