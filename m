From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: enable on darwin
Date: Thu, 30 Oct 2025 19:48:43 +0000
Message-ID: <457072.patch.31dd6d8bf036@nixpkgs.nixlore.dev>
In-Reply-To: <457072@nixpkgs.nixlore.dev>
References: <457072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457072/commits/31dd6d8bf03661a20a652a526d6cdf1144ece0d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iamdata/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index fee8b1341676..d7e62a3d31c3 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-83vicOeL/CufgkOO+oKLbydv0Hu08kMcPxVjrQGzn3c=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ hatchling ];
 
   nativeCheckInputs = [ pytestCheckHook ];
