From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uriparser: 1.0.2 -> 1.0.3
Date: Fri, 06 Nov 2026 12:06:57 +0000
Message-ID: <583988.patch.dca0508b1078@nixpkgs.nixlore.dev>
In-Reply-To: <583988@nixpkgs.nixlore.dev>
References: <583988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583988/commits/dca0508b10780e2b0156c02ce1a0c5a4761a2956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uriparser/uriparser/compare/uriparser-1.0.2...uriparser-1.0.3

Changelog: https://github.com/uriparser/uriparser/blob/uriparser-1.0.3/ChangeLog
---
 pkgs/by-name/ur/uriparser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
index 54ed6ee67c37..5cb5e3ebb36f 100644
--- a/pkgs/by-name/ur/uriparser/package.nix
+++ b/pkgs/by-name/ur/uriparser/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uriparser";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "uriparser";
     repo = "uriparser";
     tag = "uriparser-${finalAttrs.version}";
-    hash = "sha256-BM2Nf7iKlS336RG7f+ZKBm/+yru5wB9p2TVdY7kYgKg=";
+    hash = "sha256-F+ensWocQruYExIgygWsZyJoiyehpxicMpZTn1naKqU=";
   };
 
   nativeBuildInputs = [ cmake ];
