From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.asn1ate: use tag in src
Date: Wed, 03 Jun 2026 13:19:59 +0000
Message-ID: <527557.patch.33c913ac83c8@nixpkgs.nixlore.dev>
In-Reply-To: <527557@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557/commits/33c913ac83c840a915d1453a86ede5ecb751b08f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1ate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index 65e0fd4adcf6..2eb3138a5d1c 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     hash = "sha256-hdQJtgNGakuiQrEJwSqOy19R7EkEM6ceyE1jrx/ZEN0=";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     owner = "schneider-electric";
     repo = "asn1ate";
   };
