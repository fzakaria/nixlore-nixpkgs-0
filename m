From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qiling: mark as broken
Date: Mon, 06 Oct 2025 18:34:50 +0000
Message-ID: <449224.patch.56b3e258633a@nixpkgs.nixlore.dev>
In-Reply-To: <449224@nixpkgs.nixlore.dev>
References: <449224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449224/commits/56b3e258633aa42c4a17fd40763efc867f1291a5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer builds using current cmake. Last source update was 2022.
---
 pkgs/development/python-modules/qiling/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
index 34de987c8e4e..3e4cdc3d0d4e 100644
--- a/pkgs/development/python-modules/qiling/default.nix
+++ b/pkgs/development/python-modules/qiling/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
     homepage = "https://qiling.io/";
     changelog = "https://github.com/qilingframework/qiling/releases/tag/${version}";
     license = licenses.gpl2Only;
+    broken = true;
     maintainers = [ ];
   };
 }
