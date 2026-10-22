From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hass-splunk: 0.1.4 -> 0.2.0
Date: Thu, 22 Oct 2026 21:22:36 +0000
Message-ID: <577533.patch.e75e732b349a@nixpkgs.nixlore.dev>
In-Reply-To: <577533@nixpkgs.nixlore.dev>
References: <577533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577533/commits/e75e732b349a0225cc1b8c07aa1ffe83c76a4199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-splunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-splunk/default.nix b/pkgs/development/python-modules/hass-splunk/default.nix
index 8591233b926c..ad7fbe6dc855 100644
--- a/pkgs/development/python-modules/hass-splunk/default.nix
+++ b/pkgs/development/python-modules/hass-splunk/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "hass-splunk";
-  version = "0.1.4";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bre77";
     repo = "hass_splunk";
     tag = "v${version}";
-    hash = "sha256-PvTmzMYlmZYjs9CnOPbjFneiZPgfDTlVqRtfl53uY78=";
+    hash = "sha256-phRCE8EOI8agXdhQ+4ur7UsoG0CqavGLm3vfuA/W5Es=";
   };
 
   build-system = [ setuptools ];
