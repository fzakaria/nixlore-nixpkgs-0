From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/52] slobdict: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:49 +0000
Message-ID: <564645.patch.39a25d8f981c@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/39a25d8f981cea57ebb076f6b19d1d2bf2e41be8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slobdict/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sl/slobdict/package.nix b/pkgs/by-name/sl/slobdict/package.nix
index 3bd9099dea35..cc046555cecc 100644
--- a/pkgs/by-name/sl/slobdict/package.nix
+++ b/pkgs/by-name/sl/slobdict/package.nix
@@ -92,8 +92,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  strictDeps = true;
-
   passthru = {
     extensionPortalSlug = "slobdict";
     extensionUuid = "slobdict@muntashir.dev";
