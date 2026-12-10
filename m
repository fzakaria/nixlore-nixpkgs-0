From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] rnmon: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:40 +0000
Message-ID: <600188.patch.b6ed93b85da4@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/b6ed93b85da4b56db6a799a361fb907edf7fca8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98740fc744ec7937f5aa6b01df282aa33dfe64d9)
---
 pkgs/by-name/rn/rnmon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rnmon/package.nix b/pkgs/by-name/rn/rnmon/package.nix
index 92e068096b68..09440fd48421 100644
--- a/pkgs/by-name/rn/rnmon/package.nix
+++ b/pkgs/by-name/rn/rnmon/package.nix
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "RNS Monitoring Agent";
     homepage = "https://github.com/lbatalha/rnmon";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "rnmon";
   };
 })
