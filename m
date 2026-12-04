From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.9.0 -> 4.9.3
Date: Fri, 04 Dec 2026 08:07:33 +0000
Message-ID: <597399.patch.40baa450dd40@nixpkgs.nixlore.dev>
In-Reply-To: <597399@nixpkgs.nixlore.dev>
References: <597399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597399/commits/40baa450dd402eb1c78d532608afa77bdd144118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index 911d0d182b78..b84aea1acf6c 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.9.0";
+  version = "4.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-AZQzt/JoCvGtz4AR7afI4k1BFrYjmq5Vp+NFbxzED9c=";
+    hash = "sha256-sNWNs6tqNrVlojPt8YtMDYRMuh5td0D7Co1zEAKnLAQ=";
   };
 
   postPatch = ''
