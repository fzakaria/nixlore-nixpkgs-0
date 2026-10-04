From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lamb: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 15:03:48 +0000
Message-ID: <570178.patch.56bda8c4829a@nixpkgs.nixlore.dev>
In-Reply-To: <570178@nixpkgs.nixlore.dev>
References: <570178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570178/commits/56bda8c4829ac28f9c7d251603937704db14f329
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/la/lamb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lamb/package.nix b/pkgs/by-name/la/lamb/package.nix
index 2da378a2dd7c..0cca4c48a3c5 100644
--- a/pkgs/by-name/la/lamb/package.nix
+++ b/pkgs/by-name/la/lamb/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lamb";
-  version = "unstable-2025-12-22";
+  version = "0-unstable-2025-12-22";
 
   src = fetchFromGitHub {
     owner = "tsoding";
