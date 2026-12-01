From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-manager: 3.0.2 -> 3.1.0
Date: Tue, 01 Dec 2026 21:12:43 +0000
Message-ID: <596283.patch.71511184f537@nixpkgs.nixlore.dev>
In-Reply-To: <596283@nixpkgs.nixlore.dev>
References: <596283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596283/commits/71511184f537d400dd00e58c6fc9d1775587a80a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-manager/package.nix b/pkgs/by-name/gi/git-credential-manager/package.nix
index 9cfaf2769986..2eeb7203df3d 100644
--- a/pkgs/by-name/gi/git-credential-manager/package.nix
+++ b/pkgs/by-name/gi/git-credential-manager/package.nix
@@ -37,13 +37,13 @@ assert
 
 buildDotnetModule rec {
   pname = "git-credential-manager";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "git-ecosystem";
     repo = "git-credential-manager";
     rev = "v${version}";
-    hash = "sha256-IYFF5is1J9lO3nbaByGJRPAdGFmD7bw1H+R5NrMKSjg=";
+    hash = "sha256-3wqW1mwQzPQ5hTDTxvWDczJTxjTSPSYM8pFU5loVYJA=";
   };
 
   projectFile = "src/git-credential-manager/git-credential-manager.csproj";
