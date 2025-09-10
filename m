From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 5.6.0 -> 5.6.1
Date: Wed, 10 Sep 2025 00:24:54 +0000
Message-ID: <441622.patch.68d9614aa6e7@nixpkgs.nixlore.dev>
In-Reply-To: <441622@nixpkgs.nixlore.dev>
References: <441622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441622/commits/68d9614aa6e7be9c32ea2bb5af5c676e06301711
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/podman/blob/v5.6.1/RELEASE_NOTES.md
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 27705ccd4366..3975102d5255 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -70,13 +70,13 @@ let
 in
 buildGoModule rec {
   pname = "podman";
-  version = "5.6.0";
+  version = "5.6.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     rev = "v${version}";
-    hash = "sha256-0w22mEbp1RRQlVqAKx0oHG0dVoC6m6Oo2l5RaL05t/A=";
+    hash = "sha256-i1AXjLg28VV5vHMdywlCHB9kIALXToVx/4ujaNe9Dc0=";
   };
 
   patches = [
