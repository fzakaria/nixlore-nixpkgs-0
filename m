From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] cocom: add changelog to meta
Date: Wed, 19 Aug 2026 10:14:33 +0000
Message-ID: <554240.patch.b1c4946b9b43@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/b1c4946b9b43a75f1834e9816ea00eab196a4b3e
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add changelog URL to package metadata
---
 pkgs/by-name/co/cocom/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cocom/package.nix b/pkgs/by-name/co/cocom/package.nix
index 26e838998ca8..f86a059febf6 100644
--- a/pkgs/by-name/co/cocom/package.nix
+++ b/pkgs/by-name/co/cocom/package.nix
@@ -11,8 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "LamdaLamdaLamda";
     repo = "cocom";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Kdkpal+jPudmkzNM1dVa5L89YZ61Us17sEk9Iwb2sNk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kdkpal+jPudmkzNM1dVa5L89YZ61Us17sEk9Iwb2sNk=";
   };
 
   cargoHash = "sha256-SwrweqDUPQVhqSZxkwvu+fPUka9/5KG8cy1YeG1Nm4o=";
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "NTP client";
     homepage = "https://github.com/LamdaLamdaLamda/cocom";
+    changelog = "https://github.com/LamdaLamdaLamda/cocom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cocom";
