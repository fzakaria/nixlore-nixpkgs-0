From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/52] satellite: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:45 +0000
Message-ID: <564645.patch.73d6a195cd0e@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/73d6a195cd0e0ce70c37377c29360cbe457165b5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satellite/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index 8b5689061046..d34f544005f5 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -40,8 +40,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pynmea2
   ];
 
-  strictDeps = true;
-
   passthru = {
     updateScript = nix-update-script { };
   };
