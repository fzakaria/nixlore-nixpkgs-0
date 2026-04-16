From: "Junaid Q" <j@junaidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cozempic: enable __structuredAttrs
Date: Thu, 16 Apr 2026 08:57:02 +0000
Message-ID: <510534.patch.0ead8b89d46f@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/0ead8b89d46f765855c0ca5f3dcef34f5d91bb85
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index d8dad5b9183f..9240e29d39de 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -9,6 +9,8 @@ python3Packages.buildPythonApplication rec {
   version = "1.7.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-mHjKHg3d5ptHjWbwzgtNWrtJ7MEF9JPlH/+gpzhDaog=";
