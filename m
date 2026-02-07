From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lichess-external-engine: rm meta with lib
Date: Sat, 07 Feb 2026 11:39:19 +0000
Message-ID: <487931.patch.6bd048ee6284@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/6bd048ee6284e9a42a9767605d254a2905a073ef
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/li/lichess-external-engine/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index c8a388127917..36f2eae9e590 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -37,11 +37,12 @@ buildPythonApplication (finalAttrs: {
     $out/bin/lichess-external-engine --help
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Using engines running outside of the browser for analysis on lichess";
     homepage = "https://github.com/lichess-org/external-engine";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ malix ];
     mainProgram = "lichess-external-engine";
   };
+
 })
