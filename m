From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckling-proxy: fix version
Date: Wed, 29 Jul 2026 02:43:22 +0000
Message-ID: <546931.patch.2cc44d26c395@nixpkgs.nixlore.dev>
In-Reply-To: <546931@nixpkgs.nixlore.dev>
References: <546931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546931/commits/2cc44d26c39561d45a0d001f22e3233c68ab1d3c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckling-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckling-proxy/package.nix b/pkgs/by-name/du/duckling-proxy/package.nix
index 857cacf04999..2d41d1776191 100644
--- a/pkgs/by-name/du/duckling-proxy/package.nix
+++ b/pkgs/by-name/du/duckling-proxy/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "duckling-proxy";
-  version = "2021-07-23-unstable";
+  version = "0.2.1-unstable-2021-07-23";
 
   src = fetchFromGitHub {
     owner = "LukeEmmet";
