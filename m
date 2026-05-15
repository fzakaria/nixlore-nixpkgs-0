From: "nothingneko" <me@jaiden.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/by-name/fl/flatbuddy/package.nix
Date: Fri, 15 May 2026 19:28:05 +0000
Message-ID: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
In-Reply-To: <520605@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605/commits/36c02c566d5a069f21924e42cfa6b67142ab116f
X-GitHub-Login: nothingneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/fl/flatbuddy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
index 3869c235b14f..a860d3956307 100644
--- a/pkgs/by-name/fl/flatbuddy/package.nix
+++ b/pkgs/by-name/fl/flatbuddy/package.nix
@@ -12,6 +12,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatbuddy";
   version = "0.1.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tulilirockz";
