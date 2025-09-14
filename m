From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metee: 6.0.1 -> 6.0.2
Date: Sun, 14 Sep 2025 19:57:29 +0000
Message-ID: <442985.patch.042f93fdb76d@nixpkgs.nixlore.dev>
In-Reply-To: <442985@nixpkgs.nixlore.dev>
References: <442985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442985/commits/042f93fdb76de2285b9bb1de6a169be501f61763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
index 4c4da94e18d3..144ee6ba2f61 100644
--- a/pkgs/by-name/me/metee/package.nix
+++ b/pkgs/by-name/me/metee/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "metee";
-  version = "6.0.1";
+  version = "6.0.2";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "metee";
     tag = finalAttrs.version;
-    hash = "sha256-PwIadjg1D7WumqVgkpfnXkdUzIOjzA+b3Jjk30epAE8=";
+    hash = "sha256-eQpw0VdO+JGtgW4FGduoxY0Gji4hFPSONcEzDRcgWGU=";
   };
 
   nativeBuildInputs = [ cmake ];
