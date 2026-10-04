From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lalezar-fonts: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 15:04:11 +0000
Message-ID: <570179.patch.9b2d4cec637e@nixpkgs.nixlore.dev>
In-Reply-To: <570179@nixpkgs.nixlore.dev>
References: <570179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570179/commits/9b2d4cec637e821211ec109c872e1dc0d1692cca
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/la/lalezar-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lalezar-fonts/package.nix b/pkgs/by-name/la/lalezar-fonts/package.nix
index 8a1da894e179..1d81e59855b1 100644
--- a/pkgs/by-name/la/lalezar-fonts/package.nix
+++ b/pkgs/by-name/la/lalezar-fonts/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "lalezar-fonts";
-  version = "unstable-2017-02-28";
+  version = "1.003-unstable-2017-02-28";
 
   src = fetchFromGitHub {
     owner = "BornaIz";
