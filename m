From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jinja2-humanize-extension: 0.4.0 -> 0.4.1
Date: Wed, 06 May 2026 20:46:43 +0000
Message-ID: <517430.patch.74a1837f216c@nixpkgs.nixlore.dev>
In-Reply-To: <517430@nixpkgs.nixlore.dev>
References: <517430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517430/commits/74a1837f216c6ce5475f80043d1282480e325dc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jinja2-humanize-extension/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
index c5285ad504da..894bdbf4f852 100644
--- a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
+++ b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "jinja2-humanize-extension";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metwork-framework";
     repo = "jinja2_humanize_extension";
     tag = "v${version}";
-    hash = "sha256-bSSwPCPLIWIRhIgaSwHnVTj5mpvwn259GXYeGr5NHBQ=";
+    hash = "sha256-hB43GWnuxWoSgkiQp1mhLgve75VuePdse5euObqILBk=";
   };
 
   build-system = [
