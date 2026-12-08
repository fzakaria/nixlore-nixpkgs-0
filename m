From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] w3m: fix license
Date: Tue, 08 Dec 2026 16:08:36 +0000
Message-ID: <599464.patch.8de1dd0c8de7@nixpkgs.nixlore.dev>
In-Reply-To: <599464@nixpkgs.nixlore.dev>
References: <599464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599464/commits/8de1dd0c8de7e01c31ad5d86b362303955e0b741
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

w3m is licensed under the 'w3m' license

(cherry picked from commit 8a9849af062a37f9faaa0322252d2b0c9ccfffb5)
---
 pkgs/by-name/w3/w3m/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 9014f39f8256..007250a630e8 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
       toastal
     ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
+    license = lib.licenses.w3m;
     mainProgram = "w3m";
   };
 })
