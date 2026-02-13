From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hass-splunk: 0.1.2 -> 0.1.4
Date: Fri, 13 Feb 2026 02:49:07 +0000
Message-ID: <489988.patch.871e42e3f069@nixpkgs.nixlore.dev>
In-Reply-To: <489988@nixpkgs.nixlore.dev>
References: <489988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489988/commits/871e42e3f0698e0a3229e6839ce8879ee35a9c41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-splunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-splunk/default.nix b/pkgs/development/python-modules/hass-splunk/default.nix
index a336bac3a42a..8591233b926c 100644
--- a/pkgs/development/python-modules/hass-splunk/default.nix
+++ b/pkgs/development/python-modules/hass-splunk/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "hass-splunk";
-  version = "0.1.2";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bre77";
     repo = "hass_splunk";
     tag = "v${version}";
-    hash = "sha256-bgF6gHAA57MiWdmpwilGa+l05/ETKdpyi2naVagkRlc=";
+    hash = "sha256-PvTmzMYlmZYjs9CnOPbjFneiZPgfDTlVqRtfl53uY78=";
   };
 
   build-system = [ setuptools ];
