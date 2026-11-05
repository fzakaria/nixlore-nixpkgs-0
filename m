From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.oci: add FKouhai as maintainer
Date: Thu, 05 Nov 2026 17:59:58 +0000
Message-ID: <583705.patch.7359b48e53b5@nixpkgs.nixlore.dev>
In-Reply-To: <583705@nixpkgs.nixlore.dev>
References: <583705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583705/commits/7359b48e53b5d40e88b03441767bf527d930b3ee
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 4df5ccc28cdf..8eb3cb50e8c4 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage rec {
       ];
     maintainers = with lib.maintainers; [
       ilian
+      FKouhai
     ];
   };
 }
