From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunatone-rest-api-client: 0.10.3 -> 0.11.2
Date: Sun, 11 Oct 2026 12:36:49 +0000
Message-ID: <572797.patch.5d57e4ad8839@nixpkgs.nixlore.dev>
In-Reply-To: <572797@nixpkgs.nixlore.dev>
References: <572797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572797/commits/5d57e4ad88394e6b80dad354f52ba5d99b4b8588
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lunatone-rest-api-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
index 3c85e6eceb3d..8dfaf8e26143 100644
--- a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
+++ b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "lunatone-rest-api-client";
-  version = "0.10.3";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "lunatone-public";
     repo = "lunatone-rest-api-client";
     tag = "v${version}";
-    hash = "sha256-3yb1D3MTYKyL2EjzRqKTNhVCaYqzkxrj9Lfy9FFTdaw=";
+    hash = "sha256-O2/QNmPGewlQpPirO8ulUHf4BilNAEG3+wgOQ7hKVmk=";
   };
 
   build-system = [ hatchling ];
