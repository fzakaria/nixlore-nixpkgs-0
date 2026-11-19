From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functiontrace-server: 0.8.6 -> 0.8.7
Date: Thu, 19 Nov 2026 18:43:16 +0000
Message-ID: <590553.patch.85fa9dddba24@nixpkgs.nixlore.dev>
In-Reply-To: <590553@nixpkgs.nixlore.dev>
References: <590553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590553/commits/85fa9dddba24e0e458d8e9084e5f5b1bada684f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/functiontrace-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/functiontrace-server/package.nix b/pkgs/by-name/fu/functiontrace-server/package.nix
index 95583d1fab82..1aba921ddb28 100644
--- a/pkgs/by-name/fu/functiontrace-server/package.nix
+++ b/pkgs/by-name/fu/functiontrace-server/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "functiontrace-server";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-f/DpT5IYhUA/+w+QK3Itk4bBaYRFhGOWQbN51YYrmxA=";
+    hash = "sha256-ejwYax2L4737JjLrnPLIw7OhTft0lhJ9egRBYDhM53E=";
   };
 
-  cargoHash = "sha256-rDCIzJUFA+2iEpITg3MuKFfgiyQ6GtMvIigiHkX70M8=";
+  cargoHash = "sha256-YSZ2jRKsdi5DVnVQs7/XAp1BJpLEQ7o/2q9iH1ErT3s=";
 
   passthru.updateScript = nix-update-script { };
 
