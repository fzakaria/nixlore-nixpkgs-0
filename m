From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-duco-client: 0.4.1 -> 0.6.2
Date: Tue, 19 May 2026 07:22:00 +0000
Message-ID: <521845.patch.4760efaf72c2@nixpkgs.nixlore.dev>
In-Reply-To: <521845@nixpkgs.nixlore.dev>
References: <521845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521845/commits/4760efaf72c2ef6335708d948095e8508a797ead
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-duco-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-duco-client/default.nix b/pkgs/development/python-modules/python-duco-client/default.nix
index 7a079ed02de8..32dd82c536d0 100644
--- a/pkgs/development/python-modules/python-duco-client/default.nix
+++ b/pkgs/development/python-modules/python-duco-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-duco-client";
-  version = "0.4.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldvdmeer";
     repo = "python-duco-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q7Y+66/vJvm05gHyg8mk0vWYySso3DDRvqw6w9hvn9w=";
+    hash = "sha256-259aAdOltH/Yr+acIhFCe6M/JXCUQS80e8b15wlnVQM=";
   };
 
   build-system = [ setuptools ];
