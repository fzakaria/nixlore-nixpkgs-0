From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multi-scrobbler: 0.19.2 -> 0.20.3
Date: Sun, 01 Nov 2026 09:15:42 +0000
Message-ID: <581687.patch.e420d56eec81@nixpkgs.nixlore.dev>
In-Reply-To: <581687@nixpkgs.nixlore.dev>
References: <581687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581687/commits/e420d56eec81efa3e357f36d66e1fb63a1c31ef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multi-scrobbler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
index 576c43fe806f..a1ac3c515a42 100644
--- a/pkgs/by-name/mu/multi-scrobbler/package.nix
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -9,18 +9,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "multi-scrobbler";
-  version = "0.19.2";
+  version = "0.20.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FoxxMD";
     repo = "multi-scrobbler";
     tag = finalAttrs.version;
-    hash = "sha256-werlhhYukOhzPc5WfMeDf5fE7dPtgyxw1BIKesYUr2Q=";
+    hash = "sha256-3WMMaMu5OfLa410gJTL2n6JHSuO6Fv4SBTez1sMrPsY=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-QkIvTLBKScxFYdvDsh6vZBPj0GH3LN4luWAqpKjKIxw=";
+  npmDepsHash = "sha256-giuREugFenmlvX7ZGP3Tyiy9bonuxZOe/KSUPfqCOjA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
