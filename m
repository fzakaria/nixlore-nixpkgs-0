From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vicinae: 0.16.2 -> 0.16.5
Date: Wed, 12 Nov 2025 13:38:52 +0000
Message-ID: <460926.patch.d78a14374927@nixpkgs.nixlore.dev>
In-Reply-To: <460926@nixpkgs.nixlore.dev>
References: <460926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460926/commits/d78a14374927479b8bf0108680cddf044cd05b7a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/vicinaehq/vicinae/releases/tag/v0.16.3
- https://github.com/vicinaehq/vicinae/releases/tag/v0.16.4
- https://github.com/vicinaehq/vicinae/releases/tag/v0.16.5
---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index e0e3e9a4e155..07657c03267c 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.16.2";
+  version = "0.16.5";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CNL45FJG8JAtFFbc8V8Hhf+RwZuWXFwz/v5E1yAi1bQ=";
+    hash = "sha256-smhbchRZmp7DwRLGA3QoI12kQuMVaxiNkhzfC+n19+4=";
   };
 
   apiDeps = fetchNpmDeps {
