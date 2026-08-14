From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nilearn: modernize
Date: Fri, 14 Aug 2026 21:50:23 +0000
Message-ID: <552801.patch.76b600913fe4@nixpkgs.nixlore.dev>
In-Reply-To: <552801@nixpkgs.nixlore.dev>
References: <552801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552801/commits/76b600913fe48e7d5459fb03c15b1f798e02ea41
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nilearn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 8c7b2e837914..dc87a47e0a35 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage (finalAttrs: {
   pname = "nilearn";
   version = "0.14.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nilearn";
