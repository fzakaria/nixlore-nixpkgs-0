From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrum: add ryand56 as maintainer
Date: Wed, 25 Feb 2026 08:12:11 +0000
Message-ID: <493938.patch.8f47493f7e41@nixpkgs.nixlore.dev>
In-Reply-To: <493938@nixpkgs.nixlore.dev>
References: <493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493938/commits/8f47493f7e418111f6bb35d417e57cf7a9ac0249
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index b32559d8293d..3bde96adaf13 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -171,6 +171,7 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       np
       prusnak
+      ryand56
     ];
     mainProgram = "electrum";
   };
