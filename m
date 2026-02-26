From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] birdfont: fix GCC15 error
Date: Thu, 26 Feb 2026 15:36:51 +0000
Message-ID: <494410.patch.d3520614a764@nixpkgs.nixlore.dev>
In-Reply-To: <494410@nixpkgs.nixlore.dev>
References: <494410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494410/commits/d3520614a7649ed3c40e28f746df6a6b302e1265
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aliaksandr <41731334+qweered@users.noreply.github.com>
---
 pkgs/by-name/bi/birdfont/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/birdfont/package.nix b/pkgs/by-name/bi/birdfont/package.nix
index 3e5c63360d4b..64d99a89ea4a 100644
--- a/pkgs/by-name/bi/birdfont/package.nix
+++ b/pkgs/by-name/bi/birdfont/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "birdfont";
-  version = "2.33.6-unstable-2025-11-23";
+  version = "2.33.6-unstable-2025-11-23"; # For gcc15 error fix, remove unstable versioning in next release
 
   src = fetchFromGitHub {
     owner = "johanmattssonm";
