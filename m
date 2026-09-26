From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tesla-protocol: 2.0.0 -> 3.0.0
Date: Sat, 26 Sep 2026 18:58:32 +0000
Message-ID: <567219.patch.bf6d9e9a57bd@nixpkgs.nixlore.dev>
In-Reply-To: <567219@nixpkgs.nixlore.dev>
References: <567219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567219/commits/bf6d9e9a57bd23cf88336c899d7bbe8149927276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesla-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-protocol/default.nix b/pkgs/development/python-modules/tesla-protocol/default.nix
index f9d5a4e88afb..44f51586d400 100644
--- a/pkgs/development/python-modules/tesla-protocol/default.nix
+++ b/pkgs/development/python-modules/tesla-protocol/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-protocol";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "tesla-protocol";
     tag = "@teslemetry/tesla-protocol@${finalAttrs.version}";
-    hash = "sha256-Zii0Hq4ow7tyMD2Vsjj8wMF4xAHIAYUHeum3htWcRx4=";
+    hash = "sha256-q5GDWaxgxVH9ZUiu0dKVcKJUo7A/pK+YtVvMrM6Ys88=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
