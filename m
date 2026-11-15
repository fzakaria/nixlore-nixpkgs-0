From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitsubishi-comfort: 0.6.1 -> 0.6.2
Date: Sun, 15 Nov 2026 21:30:07 +0000
Message-ID: <588760.patch.106626cc6db5@nixpkgs.nixlore.dev>
In-Reply-To: <588760@nixpkgs.nixlore.dev>
References: <588760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588760/commits/106626cc6db54d8e3c539ff818f495c84b4336f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mitsubishi-comfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitsubishi-comfort/default.nix b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
index fc991c9f94f3..385e1f208cbb 100644
--- a/pkgs/development/python-modules/mitsubishi-comfort/default.nix
+++ b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitsubishi-comfort";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nikolairahimi";
     repo = "mitsubishi-comfort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/bQCSxZNYT8Uy2MKvW3QrIMtibMA31oAd1u9e8eMFJU=";
+    hash = "sha256-DvMEw8NdUrohBDvxQaRdOZSf3qlugsfMkV7nXLMUgCs=";
   };
 
   build-system = [ setuptools ];
