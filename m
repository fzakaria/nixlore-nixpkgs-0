From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.9 -> 5.12.11
Date: Fri, 25 Sep 2026 07:53:14 +0000
Message-ID: <566753.patch.854e704809ac@nixpkgs.nixlore.dev>
In-Reply-To: <566753@nixpkgs.nixlore.dev>
References: <566753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566753/commits/854e704809acb2416ec829f8583469376a0dc93b
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index e8765ddaa781..37a6af8c7f21 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,7 +14,7 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.9";
+  version = "5.12.11";
 
   src = fetchFromGitHub {
     owner = "Alinto";
