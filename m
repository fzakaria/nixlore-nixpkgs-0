From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] dyndnsc: use changelog file instead of release notes
Date: Wed, 29 Apr 2026 18:41:33 +0000
Message-ID: <514815.patch.536606e220f7@nixpkgs.nixlore.dev>
In-Reply-To: <514815@nixpkgs.nixlore.dev>
References: <514815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514815/commits/536606e220f72157fa18c49e49e0c49a6884ac5a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it compatible with unstable revisions
---
 pkgs/by-name/dy/dyndnsc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyndnsc/package.nix b/pkgs/by-name/dy/dyndnsc/package.nix
index 77bdc0837705..1dd0ce5f1895 100644
--- a/pkgs/by-name/dy/dyndnsc/package.nix
+++ b/pkgs/by-name/dy/dyndnsc/package.nix
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       external notification services.
     '';
     homepage = "https://github.com/infothrill/python-dyndnsc";
-    changelog = "https://github.com/infothrill/python-dyndnsc/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/infothrill/python-dyndnsc/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "dyndnsc";
