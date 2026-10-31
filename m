From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uriparser: 1.0.2 -> 1.0.3
Date: Sat, 31 Oct 2026 04:06:46 +0000
Message-ID: <581257.patch.bfcef820eccf@nixpkgs.nixlore.dev>
In-Reply-To: <581257@nixpkgs.nixlore.dev>
References: <581257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581257/commits/bfcef820eccfe6cbdd5265021bd3a1be1d013205
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
