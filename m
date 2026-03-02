From: "anddani" <andredanielsson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] magi: use tag instead of rev
Date: Mon, 02 Mar 2026 23:56:04 +0000
Message-ID: <496017.patch.c978f6733435@nixpkgs.nixlore.dev>
In-Reply-To: <496017@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017/commits/c978f6733435ba5c1b237a3cd2461c760f29d068
X-GitHub-Login: anddani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
index 8f893acd1d83..791b87cb54cf 100644
--- a/pkgs/by-name/ma/magi/package.nix
+++ b/pkgs/by-name/ma/magi/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anddani";
     repo = "magi";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3hJL2ewKEH5w5G4FOvXKjo9jXGQW3rQ14cEBE9+Rtzs=";
   };
 
