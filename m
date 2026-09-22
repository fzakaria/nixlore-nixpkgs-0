From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerf: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:46:50 +0000
Message-ID: <565849.patch.4f316e4df563@nixpkgs.nixlore.dev>
In-Reply-To: <565849@nixpkgs.nixlore.dev>
References: <565849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565849/commits/4f316e4df563b332a04f3ca0205d16f8d66fb07a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/development/interpreters/kerf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/kerf/default.nix b/pkgs/development/interpreters/kerf/default.nix
index 3262bb19976c..529c41bd22be 100644
--- a/pkgs/development/interpreters/kerf/default.nix
+++ b/pkgs/development/interpreters/kerf/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kerf";
-  version = "unstable-2022-08-05";
+  version = "0-unstable-2022-07-24";
 
   src = fetchFromGitHub {
     owner = "kevinlawler";
