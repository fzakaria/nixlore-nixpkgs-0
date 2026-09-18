From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/52] aurea: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:10 +0000
Message-ID: <564645.patch.00e130971b6d@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/00e130971b6d0124751d932b9eea5036e51852a7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurea/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/au/aurea/package.nix b/pkgs/by-name/au/aurea/package.nix
index 4d804aecde98..000cbc21304d 100644
--- a/pkgs/by-name/au/aurea/package.nix
+++ b/pkgs/by-name/au/aurea/package.nix
@@ -46,8 +46,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pillow
   ];
 
-  strictDeps = true;
-
   dontWrapGApps = true;
 
   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
