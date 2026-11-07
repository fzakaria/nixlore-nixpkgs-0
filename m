From: "OscarLezcano" <oscar.lezcano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencode: refactor re-adding the Darwin commentary
Date: Sat, 07 Nov 2026 22:27:14 +0000
Message-ID: <584721.patch.4dbd52fe8965@nixpkgs.nixlore.dev>
In-Reply-To: <584721@nixpkgs.nixlore.dev>
References: <584721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584721/commits/4dbd52fe8965c4912f0ddadc686d42221f981909
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 7807361138fc..dd92ea684680 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -77,6 +77,7 @@ let
       # NOTE: Required else we get errors that our fixed-output derivation references store paths
       dontFixup = true;
 
+      # NOTE2: It’s likely that the Darwin hash will also need to be changed, but I have an idea of ​​how to test it
       outputHash =
         if stdenv.hostPlatform.isLinux then
           "sha256-e8mDIxjjiSQ9AZEZJ6WL2FxrH62iX7WIwQnfvgFD3H0="
