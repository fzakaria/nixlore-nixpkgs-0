From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedx-python: 7.6.0 -> 9.0.2
Date: Wed, 11 Nov 2026 20:28:19 +0000
Message-ID: <586891.patch.235c2e5f525d@nixpkgs.nixlore.dev>
In-Reply-To: <586891@nixpkgs.nixlore.dev>
References: <586891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586891/commits/235c2e5f525de9e11e7ad38bbf5d2a48bc16fe19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-python/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedx-python/package.nix b/pkgs/by-name/cy/cyclonedx-python/package.nix
index 4128cbbfd43f..c387253ae3c7 100644
--- a/pkgs/by-name/cy/cyclonedx-python/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-python/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cyclonedx-python";
-  version = "7.6.0";
+  version = "9.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pncpP2TYRBuP41YieoVhP30dyNcotQPNJrTuFKNVP/0=";
+    hash = "sha256-xBzYiRQtlZNBEU3OrV1HXhgHHlgIerQC/7NWtpL6KFQ=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
