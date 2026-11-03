From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitsubishi-comfort: 0.6.0 -> 0.6.1
Date: Tue, 03 Nov 2026 22:52:21 +0000
Message-ID: <582866.patch.5c002ef97eac@nixpkgs.nixlore.dev>
In-Reply-To: <582866@nixpkgs.nixlore.dev>
References: <582866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582866/commits/5c002ef97eacf293738f14d6effde5f01be8adf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mitsubishi-comfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitsubishi-comfort/default.nix b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
index 41e53d51094f..fc991c9f94f3 100644
--- a/pkgs/development/python-modules/mitsubishi-comfort/default.nix
+++ b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitsubishi-comfort";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nikolairahimi";
     repo = "mitsubishi-comfort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QZ7beyrniBrqWJYZXL9GPe16FHxKlOi+actF7Yox84c=";
+    hash = "sha256-/bQCSxZNYT8Uy2MKvW3QrIMtibMA31oAd1u9e8eMFJU=";
   };
 
   build-system = [ setuptools ];
