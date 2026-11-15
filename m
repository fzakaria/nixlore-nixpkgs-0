From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desed: 1.2.2 -> 1.2.3
Date: Sun, 15 Nov 2026 00:18:22 +0000
Message-ID: <588409.patch.622c948e0438@nixpkgs.nixlore.dev>
In-Reply-To: <588409@nixpkgs.nixlore.dev>
References: <588409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588409/commits/622c948e0438d4097533a8c043b0cd0f3c10adaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
index 034466df7303..0b5d54ee7a74 100644
--- a/pkgs/by-name/de/desed/package.nix
+++ b/pkgs/by-name/de/desed/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "desed";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "SoptikHa2";
     repo = "desed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aKkOs8IhnHjoJkXq9ryGn9fN0AmZyVTHbD/Vano+Erw=";
+    hash = "sha256-KPXXuRE8bC5DtMkHQSUPo/JKiRw8tSd938d7jUzHlh0=";
   };
 
-  cargoHash = "sha256-1vNs+viEPqmfA8AtFQaGcQwlLAbIBMHd8uMFmqm60eg=";
+  cargoHash = "sha256-baHR7XOa0pKlVobmFnkwE5/oHollQUh/5iTK9+6XRbI=";
 
   passthru.updateScript = nix-update-script { };
 
