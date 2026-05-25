From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monophony: 4.4.6 -> 4.4.13
Date: Mon, 25 May 2026 09:19:38 +0000
Message-ID: <523930.patch.45584e0f1fef@nixpkgs.nixlore.dev>
In-Reply-To: <523930@nixpkgs.nixlore.dev>
References: <523930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523930/commits/45584e0f1fef42fe97b7904b9f34de95af96840b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monophony/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 53a4a945e085..fe9fc4956603 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -12,14 +12,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "monophony";
-  version = "4.4.6";
+  version = "4.4.13";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "monophony";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aDtz1VKOx+HvZxzXVEkFe2JMwMfdXmSJKq6ilI24TnI=";
+    hash = "sha256-yOqmg4u97XihfiBlLpn66aVOfo2AB6i9hMVKLDBew2Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/source";
