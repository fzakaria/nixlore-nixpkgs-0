From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.aligator: enable __darwinAllowLocalNetworking to fix build without sandbox
Date: Fri, 05 Sep 2025 01:57:40 +0000
Message-ID: <440298.patch.a053a2e3ebb0@nixpkgs.nixlore.dev>
In-Reply-To: <440298@nixpkgs.nixlore.dev>
References: <440298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440298/commits/a053a2e3ebb01d337651dedd99ec01e875ef8e21
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aligator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aligator/default.nix b/pkgs/development/python-modules/aligator/default.nix
index 6ef954f53a0e..92527f7a5ed8 100644
--- a/pkgs/development/python-modules/aligator/default.nix
+++ b/pkgs/development/python-modules/aligator/default.nix
@@ -50,5 +50,7 @@ toPythonModule (
     pythonImportsCheck = [
       "aligator"
     ];
+
+    __darwinAllowLocalNetworking = true;
   })
 )
