From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioshelly: 13.32.0 -> 13.33.0
Date: Fri, 18 Sep 2026 03:46:52 +0000
Message-ID: <564428.patch.98ae67bc01f6@nixpkgs.nixlore.dev>
In-Reply-To: <564428@nixpkgs.nixlore.dev>
References: <564428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564428/commits/98ae67bc01f691c51d16b20bcc8b608d7ddcf8fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index d4c30ea7d9a3..588cc0a351ad 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "13.32.0";
+  version = "13.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-jZXmz491pgcLg3Vsn7n1/CuxEA8X4xZTeSxAGJmizP8=";
+    hash = "sha256-9GwPTfcMPxxK7s0NWJAKWDhpUolfg5ZybwrJH8kU5C8=";
   };
 
   build-system = [ setuptools ];
