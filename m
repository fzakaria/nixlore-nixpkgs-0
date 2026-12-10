From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.35.0 -> 1.36.0
Date: Thu, 10 Dec 2026 08:06:26 +0000
Message-ID: <600225.patch.d18c03a11e30@nixpkgs.nixlore.dev>
In-Reply-To: <600225@nixpkgs.nixlore.dev>
References: <600225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600225/commits/d18c03a11e30d43f374a77e784975ede2ef0bc9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index b1cf539bbe89..efd12754db5b 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.35.0";
+  version = "1.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rhX+8RdiwhnwSUEwXBOiABDv67t44PAIcYhlTVLd8Mw=";
+    hash = "sha256-izTaZSS1Xt0TZPSgLJIfG2tcdhWUX1kzku2ICzG2+SM=";
   };
 
   pythonRelaxDeps = true;
