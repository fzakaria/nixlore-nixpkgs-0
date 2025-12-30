From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] cosmic-notifications: 1.0.0-beta.9 -> 1.0.0
Date: Tue, 30 Dec 2025 19:47:32 +0000
Message-ID: <475390.patch.1be902b0669a@nixpkgs.nixlore.dev>
In-Reply-To: <475390@nixpkgs.nixlore.dev>
References: <475390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475390/commits/1be902b0669a07d8469baf82efe2cf88f9ac48b7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-notifications/compare/epoch-1.0.0-beta.9...epoch-1.0.0

(cherry picked from commit ed107cf54699b82fa885a391ece742a89efda343)
---
 pkgs/by-name/co/cosmic-notifications/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
index ea1d12801a1b..b0c169477252 100644
--- a/pkgs/by-name/co/cosmic-notifications/package.nix
+++ b/pkgs/by-name/co/cosmic-notifications/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-notifications";
-  version = "1.0.0-beta.9";
+  version = "1.0.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-notifications";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-2j6F2aYm/tqRlIk0i7HINGI1DuXhI3FX71ggXoPoPpY=";
+    hash = "sha256-b+YHnh5AdoqB1GDXDBPtLh8Us7vKW+S1g8QZG4deh6w=";
   };
 
-  cargoHash = "sha256-kLvfZBHJbVSceqKuB9XFshTH4Sl54hKfm8H90RUszKk=";
+  cargoHash = "sha256-zyM4iMJs2wPIKIEdji1uJF3WYpPGihFswIK5Wyf6Mns=";
 
   nativeBuildInputs = [
     just
