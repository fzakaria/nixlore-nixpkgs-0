From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio: remove redundant comment
Date: Sat, 04 Oct 2025 18:33:53 +0000
Message-ID: <448591.patch.d8f61676ff65@nixpkgs.nixlore.dev>
In-Reply-To: <448591@nixpkgs.nixlore.dev>
References: <448591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448591/commits/d8f61676ff65ad1a95a34af1665bb0ed79dd39ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d17f0c1bf89bcffad26838bbe0278250656659bd)
---
 pkgs/by-name/fa/factorio/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 378bba199366..b0d5072db3a8 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -150,7 +150,6 @@ let
                 else
                   ''
                     # Deliberately failing since username/token was not provided, so we can't fetch.
-                    # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
                     exit 1
                   '';
               failureHook = ''
