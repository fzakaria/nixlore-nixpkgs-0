From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioghost: 0.4.39 -> 0.4.40
Date: Fri, 11 Dec 2026 05:58:13 +0000
Message-ID: <600643.patch.f8a52d984b32@nixpkgs.nixlore.dev>
In-Reply-To: <600643@nixpkgs.nixlore.dev>
References: <600643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600643/commits/f8a52d984b32d9922954db72b8d2047c9aa24eb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioghost/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioghost/default.nix b/pkgs/development/python-modules/aioghost/default.nix
index 55805d8994de..fb3b39020113 100644
--- a/pkgs/development/python-modules/aioghost/default.nix
+++ b/pkgs/development/python-modules/aioghost/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioghost";
-  version = "0.4.39";
+  version = "0.4.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "aioghost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AYoW9gK2gbOIKBoAfF4JipBqVuYcboS2GK1U6mSEL/0=";
+    hash = "sha256-pWtF5jIQcI5QRglSTbhSC+LNBrItSxAfVFXg7Wz0IRc=";
   };
 
   build-system = [ hatchling ];
