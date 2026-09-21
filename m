From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lerpn: fix invalid unstable version scheme
Date: Mon, 21 Sep 2026 14:59:26 +0000
Message-ID: <565572.patch.9a9b47633252@nixpkgs.nixlore.dev>
In-Reply-To: <565572@nixpkgs.nixlore.dev>
References: <565572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565572/commits/9a9b47633252d9277f5b77c1c299c985341303d2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/le/lerpn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lerpn/package.nix b/pkgs/by-name/le/lerpn/package.nix
index 52f97939fcbc..e29c77f7ff6d 100644
--- a/pkgs/by-name/le/lerpn/package.nix
+++ b/pkgs/by-name/le/lerpn/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "lerpn";
-  version = "unstable-2023-06-09";
+  version = "0-unstable-2023-06-09";
   pyproject = true;
 
   src = fetchFromGitea {
