From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glpi-agent: 1.20 -> 1.21
Date: Fri, 09 Oct 2026 06:27:18 +0000
Message-ID: <572022.patch.62d5193d5cb4@nixpkgs.nixlore.dev>
In-Reply-To: <572022@nixpkgs.nixlore.dev>
References: <572022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572022/commits/62d5193d5cb40a116b3bf497e3c497ddf32fd658
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glpi-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
index 8b5ec8ead59a..a6e62a0a72f4 100644
--- a/pkgs/by-name/gl/glpi-agent/package.nix
+++ b/pkgs/by-name/gl/glpi-agent/package.nix
@@ -16,13 +16,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "glpi-agent";
-  version = "1.20";
+  version = "1.21";
 
   src = fetchFromGitHub {
     owner = "glpi-project";
     repo = "glpi-agent";
     tag = version;
-    hash = "sha256-2q1Isx7wFfAcyhhg4lMLV6cOXpfH+zHI9/E5rba/mSA=";
+    hash = "sha256-Sl1ozAUvRUHHjxFSYXdOVS93x/AU0Ldg5dFQfMTHylI=";
   };
 
   postPatch = ''
