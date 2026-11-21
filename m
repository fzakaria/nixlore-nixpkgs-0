From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-unstable: 2.27.4 -> 2.27.5
Date: Sat, 21 Nov 2026 01:55:27 +0000
Message-ID: <591123.patch.7a2d6c17ac52@nixpkgs.nixlore.dev>
In-Reply-To: <591123@nixpkgs.nixlore.dev>
References: <591123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591123/commits/7a2d6c17ac526e51ada919c73a9c2e7d664774ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lilypond-unstable/package.nix b/pkgs/by-name/li/lilypond-unstable/package.nix
index b469ec241883..36a1b7cd47e8 100644
--- a/pkgs/by-name/li/lilypond-unstable/package.nix
+++ b/pkgs/by-name/li/lilypond-unstable/package.nix
@@ -7,11 +7,11 @@
 
 lilypond.overrideAttrs (
   finalAttrs: prevAttrs: {
-    version = "2.27.4";
+    version = "2.27.5";
 
     src = fetchzip {
       url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
-      hash = "sha256-qQw8Z4v5/GPHHg1vPEfJU8nOprKdeMmYYdU2QDXIpH0=";
+      hash = "sha256-yA43ToU4zI8nnasZs7Jl6M325IYlEhklUs1rBjYCqCA=";
     };
 
     patches = [ ];
