From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textx: add meta.changelog
Date: Tue, 14 Oct 2025 05:28:28 +0000
Message-ID: <451873.patch.154c272c6ad5@nixpkgs.nixlore.dev>
In-Reply-To: <451873@nixpkgs.nixlore.dev>
References: <451873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451873/commits/154c272c6ad5e14430c30d2d91478de978d30e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index 35ccf0422852..de1731bae72a 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -18,7 +18,7 @@ let
     src = fetchFromGitHub {
       owner = pname;
       repo = pname;
-      rev = version;
+      tag = version;
       hash = "sha256-2ZRu7aDDiq+EUjqYI7CxzsmPNXGmWc7DI4ocVZbj3gM=";
     };
 
@@ -58,6 +58,7 @@ let
     };
 
     meta = with lib; {
+      changelog = "https://github.com/textX/textX/blob/${src.tag}/CHANGELOG.md";
       description = "Domain-specific languages and parsers in Python";
       mainProgram = "textx";
       homepage = "https://github.com/textx/textx/";
