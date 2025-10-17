From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.azure-storage-file-share: remove disabled
Date: Fri, 17 Oct 2025 11:19:29 +0000
Message-ID: <452899.patch.6edb416019f1@nixpkgs.nixlore.dev>
In-Reply-To: <452899@nixpkgs.nixlore.dev>
References: <452899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452899/commits/6edb416019f142970767ef9960b2e99778b38cb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction for Python versions older than 3.8.
---
 .../python-modules/azure-storage-file-share/default.nix        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-file-share/default.nix b/pkgs/development/python-modules/azure-storage-file-share/default.nix
index 9d124395a38c..6edd4835ab7a 100644
--- a/pkgs/development/python-modules/azure-storage-file-share/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-share/default.nix
@@ -5,7 +5,6 @@
   cryptography,
   fetchPypi,
   isodate,
-  pythonOlder,
   setuptools,
   typing-extensions,
 }:
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "12.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "azure_storage_file_share";
     inherit version;
