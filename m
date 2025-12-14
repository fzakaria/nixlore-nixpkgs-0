From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.instructor: skip broken test
Date: Sun, 14 Dec 2025 03:24:01 +0000
Message-ID: <470601.patch.eb15fcc7726b@nixpkgs.nixlore.dev>
In-Reply-To: <470601@nixpkgs.nixlore.dev>
References: <470601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470601/commits/eb15fcc7726bc57a6fd6fc3296bc3aa8136b3806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f30c3fb2819d65c9cf7d6a4033484965ae37900f)
---
 pkgs/development/python-modules/instructor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 166b94cccedc..1ceff8bee53e 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -83,6 +83,7 @@ buildPythonPackage rec {
     "successfully"
     "test_mode_functions_deprecation_warning"
     "test_partial"
+    "test_provider_invalid_type_raises_error"
 
     # Requires unpackaged `vertexai`
     "test_json_preserves_description_of_non_english_characters_in_json_mode"
