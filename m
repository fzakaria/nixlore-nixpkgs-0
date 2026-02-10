From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flashprog: Add Jared Baur (jmbaur) as another maintainer
Date: Tue, 10 Feb 2026 20:40:09 +0000
Message-ID: <489203.patch.4422a8754b2e@nixpkgs.nixlore.dev>
In-Reply-To: <489203@nixpkgs.nixlore.dev>
References: <489203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489203/commits/4422a8754b2e61ecbf2aed90ac9a004c53d6d1ca
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 159c4ca7186a..3f7d9aa58be8 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       felixsinger
       funkeleinhorn
+      jmbaur
     ];
     platforms = lib.platforms.all;
     mainProgram = "flashprog";
