From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-custom-tags-attributes: 0.3.2 -> 0.3.3
Date: Tue, 17 Mar 2026 10:16:20 +0000
Message-ID: <500687.patch.4a1f7be76b81@nixpkgs.nixlore.dev>
In-Reply-To: <500687@nixpkgs.nixlore.dev>
References: <500687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500687/commits/4a1f7be76b818bed625376e9c5fde96cc575304f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-custom-tags-attributes/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
index e9872366cbc1..2a6f07b73c7e 100644
--- a/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
+++ b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-custom-tags-attributes";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mara-Li";
     repo = "mkdocs-custom-tags-attributes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oP2yfq16gc+0aA7GOcXKZ2x4n5AakWMHy3RO3o0MaqI=";
+    hash = "sha256-AtjUMk7v3+QI76nnPslqW/8LO11ld0YLSacHI6eaurs=";
   };
 
   build-system = [
