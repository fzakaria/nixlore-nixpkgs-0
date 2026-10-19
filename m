From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.9 -> 5.12.11
Date: Mon, 19 Oct 2026 09:01:55 +0000
Message-ID: <575889.patch.30952d1fe40d@nixpkgs.nixlore.dev>
In-Reply-To: <575889@nixpkgs.nixlore.dev>
References: <575889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575889/commits/30952d1fe40df29f986ef186697232dd415144a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 854e704809acb2416ec829f8583469376a0dc93b)
---
 pkgs/by-name/so/sope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 652003a12876..dd0b276d1e6e 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,7 +14,7 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.9";
+  version = "5.12.11";
 
   src = fetchFromGitHub {
     owner = "Alinto";
