From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bubblewrap: 0.12.0 -> 0.13.0
Date: Tue, 22 Sep 2026 15:25:21 +0000
Message-ID: <565894.patch.c4d8a2c27cb0@nixpkgs.nixlore.dev>
In-Reply-To: <565894@nixpkgs.nixlore.dev>
References: <565894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565894/commits/c4d8a2c27cb0e5e58c31d482d5ce781a799f4d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bubblewrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bubblewrap/package.nix b/pkgs/by-name/bu/bubblewrap/package.nix
index 542cf9db780e..c0d9a67901e2 100644
--- a/pkgs/by-name/bu/bubblewrap/package.nix
+++ b/pkgs/by-name/bu/bubblewrap/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bubblewrap";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "bubblewrap";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VnhJ5bej3/GTHcU8+AkyR7f3J0KKDuoc94SFxo4grhk=";
+    hash = "sha256-lR9ii3Dhwpy/s7RZglbJkHyfhzZNEl3t0tXf03YGBfI=";
   };
 
   outputs = [
