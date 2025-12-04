From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] pretalx.plugins.public-voting: 1.7.1 -> 1.9.0
Date: Thu, 04 Dec 2025 01:08:27 +0000
Message-ID: <467674.patch.27a02f0b77da@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/27a02f0b77da9762e2cde1c43a191fa55bcc3afe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-public-voting/compare/v1.7.1...v1.9.0
(cherry picked from commit 8b28dbb46e3cfd53489de43680463077fb24f187)
---
 pkgs/by-name/pr/pretalx/plugins/public-voting.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/public-voting.nix b/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
index b1dd574b98da..eed5f89b46f0 100644
--- a/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-public-voting";
-  version = "1.7.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-public-voting";
     rev = "v${version}";
-    hash = "sha256-8l+ugonT0WTHyyMJnU3Vi2QVD2Xxpl286m3YEKu+Ij4=";
+    hash = "sha256-VslvZkmRy7f+rBd9re46WlmASyk01//N9+jajaSfKG4=";
   };
 
   build-system = [ setuptools ];
