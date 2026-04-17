From: "Philipp Riederer" <philipp@riederer.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okapi-ed: 0.4.1 -> 0.5.0
Date: Fri, 17 Apr 2026 08:20:52 +0000
Message-ID: <510817.patch.e9791717e3f2@nixpkgs.nixlore.dev>
In-Reply-To: <510817@nixpkgs.nixlore.dev>
References: <510817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510817/commits/e9791717e3f2a4bcd7040acc95476ec88ac7d970
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okapi-ed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
index d7ae56cc5f00..2c0b9fbdc1f5 100644
--- a/pkgs/by-name/ok/okapi-ed/package.nix
+++ b/pkgs/by-name/ok/okapi-ed/package.nix
@@ -10,16 +10,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "okapi-ed";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "nk9";
     repo = "okapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xnckb3CMB8lE1oaEbmy8etRGJB5BuSoHts0phXm48uM=";
+    hash = "sha256-1cfnEhJiCtESp+a7vEANocPgxQVr88FJf3EYLjuaIDI=";
   };
 
-  cargoHash = "sha256-g+JbSph5Fplq7SYKnWUpMQdoT989+qOe+kRUK3K+bDk=";
+  cargoHash = "sha256-+vb0ju5FUOWAUTysUYh95d0o8fzdaPlfwszGcTUPQzo=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
