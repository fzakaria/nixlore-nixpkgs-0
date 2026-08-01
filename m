From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ghui: use npmDepsFetcherVersion 2
Date: Sat, 01 Aug 2026 21:32:18 +0000
Message-ID: <548225.patch.cf8c0c8fc9f5@nixpkgs.nixlore.dev>
In-Reply-To: <548225@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225/commits/cf8c0c8fc9f579c62c38694279395b51ac4e406c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no version 3 yet, hashes will break in the future if we add a
new version.
---
 pkgs/by-name/gh/ghui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghui/package.nix b/pkgs/by-name/gh/ghui/package.nix
index bd4b30d000d5..418b8253b7a6 100644
--- a/pkgs/by-name/gh/ghui/package.nix
+++ b/pkgs/by-name/gh/ghui/package.nix
@@ -31,8 +31,8 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-pg+USHnvcxaXG/floNItLXNFJOPvuDltQCcN1qT/nng=";
-  npmDepsFetcherVersion = 3;
+  npmDepsHash = "sha256-JxyG7qMJS7zchxLIxYCmsFajUVW4fONnqgeq2iKlt4A=";
+  npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [ bun ];
 
