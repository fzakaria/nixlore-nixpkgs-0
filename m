From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Sat, 03 Jan 2026 20:22:41 +0000
Message-ID: <476689.patch.63f003d89293@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/63f003d89293bf9540f512c6809be2afbed5661a
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean-up after 7a9fddc571050d80a9db9c909fe6a0193a2dc695.

(cherry picked from commit 55efaae6a6aa90ea718849a19579b522c9212f71)
---
 ci/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 9c982dcfc032..73c05a3529f5 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -81,8 +81,6 @@ let
           };
         };
         settings.formatter.yamlfmt.excludes = [
-          # Breaks helm templating
-          "nixos/tests/k3s/k3s-test-chart/templates/*"
           # Aligns comments with whitespace
           "pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml"
           # TODO: Fix formatting for auto-generated file
