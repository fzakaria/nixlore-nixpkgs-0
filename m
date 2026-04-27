From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] serve: migrate from fetcherVersion = 2 to fetcherVersion = 3
Date: Mon, 27 Apr 2026 15:36:40 +0000
Message-ID: <514074.patch.cd560ce3768f@nixpkgs.nixlore.dev>
In-Reply-To: <514074@nixpkgs.nixlore.dev>
References: <514074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514074/commits/cd560ce3768fb4e7eb5d8686d2ce546bea6fd7ef
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
index bfbfc44ddb32..7c7cd1eb0713 100644
--- a/pkgs/by-name/se/serve/package.nix
+++ b/pkgs/by-name/se/serve/package.nix
@@ -23,8 +23,8 @@ buildNpmPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_9;
-    fetcherVersion = 2;
-    hash = "sha256-IJMu0XHwEn2TZP/He79FFGl/PeXOCTD51lIgmImpyKo=";
+    fetcherVersion = 3;
+    hash = "sha256-N5oasGilHECndJZYdRHZFvAa4aYwmPtOTBZtcty4g/k=";
   };
 
   nativeBuildInputs = [ pnpm_9 ];
