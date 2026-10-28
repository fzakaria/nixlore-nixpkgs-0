From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-unstable: 2.27.3 -> 2.27.4
Date: Wed, 28 Oct 2026 02:32:43 +0000
Message-ID: <579898.patch.2b239ee8d399@nixpkgs.nixlore.dev>
In-Reply-To: <579898@nixpkgs.nixlore.dev>
References: <579898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579898/commits/2b239ee8d399b032c9c22aa88d8dd243aa6e1ffc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lilypond-unstable/package.nix b/pkgs/by-name/li/lilypond-unstable/package.nix
index 8c0f135438d4..b469ec241883 100644
--- a/pkgs/by-name/li/lilypond-unstable/package.nix
+++ b/pkgs/by-name/li/lilypond-unstable/package.nix
@@ -7,11 +7,11 @@
 
 lilypond.overrideAttrs (
   finalAttrs: prevAttrs: {
-    version = "2.27.3";
+    version = "2.27.4";
 
     src = fetchzip {
       url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
-      hash = "sha256-DU01LcDvkDcKpjxRCn4QcQnCchJPlFHmQDfovsdvll4=";
+      hash = "sha256-qQw8Z4v5/GPHHg1vPEfJU8nOprKdeMmYYdU2QDXIpH0=";
     };
 
     patches = [ ];
