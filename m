From: "vksarchy" <vks@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] risp: fix source hash for v0.1.0
Date: Sat, 25 Jul 2026 11:13:00 +0000
Message-ID: <545571.patch.0d7d209c0cd6@nixpkgs.nixlore.dev>
In-Reply-To: <545571@nixpkgs.nixlore.dev>
References: <545571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545571/commits/0d7d209c0cd63cc9dbc45e021326563cda1c4837
X-GitHub-Login: vksarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg reported a hash mismatch against fetchFromGitHub for tag v0.1.0.
---
 pkgs/by-name/ri/risp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/risp/package.nix b/pkgs/by-name/ri/risp/package.nix
index 1e4e4fa03b2e..2b30feff208f 100644
--- a/pkgs/by-name/ri/risp/package.nix
+++ b/pkgs/by-name/ri/risp/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "vksarchy";
     repo = "risp";
     rev = "v${version}";
-    hash = "sha256-l7wGc6OKt0UvreH84+hRA6FLZguYjidV3hxpRWd1dvo=";
+    hash = "sha256-U62Hm1Po6m41+T0b2xvKqMQnQFEkcIAAUlcANRjplz8=";
   };
 
   build-system = with python3Packages; [
