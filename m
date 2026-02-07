From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] lichess-external-engine: formatting
Date: Sat, 07 Feb 2026 11:39:23 +0000
Message-ID: <487931.patch.9fb8aa1506a2@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/9fb8aa1506a209ab27ae878717c8f8b73a81db8a
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 6b55cc4395bf..945d4d46d095 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -43,5 +43,4 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [ malix ];
     mainProgram = "lichess-external-engine";
   };
-
 })
