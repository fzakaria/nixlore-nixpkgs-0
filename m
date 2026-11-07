From: "Oscar Gabriel Lezcano Ortellado" <161733470+OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencode: fix CI check
Date: Sat, 07 Nov 2026 22:27:13 +0000
Message-ID: <584721.patch.dee846aa34ef@nixpkgs.nixlore.dev>
In-Reply-To: <584721@nixpkgs.nixlore.dev>
References: <584721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584721/commits/dee846aa34efb9e2c6984065b2cc6ef3323c5ed9
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index d592f0e51c5e..7807361138fc 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -81,7 +81,6 @@ let
         if stdenv.hostPlatform.isLinux then
           "sha256-e8mDIxjjiSQ9AZEZJ6WL2FxrH62iX7WIwQnfvgFD3H0="
         else if stdenv.hostPlatform.isDarwin then
-	  # It likely needs replacing too, but I have no idea how to test it.
           "sha256-6VvzodSiEko+Q9UldOJ0V4eV2Gd6JelpYNUMBnI5W/c="
         else
           throw "Unsupported platform";
