From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart_1.webui: 2.0.5 -> 2.1.1
Date: Tue, 24 Nov 2026 01:43:11 +0000
Message-ID: <592374.patch.8378c7f64a22@nixpkgs.nixlore.dev>
In-Reply-To: <592374@nixpkgs.nixlore.dev>
References: <592374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592374/commits/8378c7f64a22dd930feb7bfaec05894adcd215b6
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/webui/compare/v2.0.5...v2.1.1
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.1.1
---
 pkgs/by-name/st/stalwart_1/webui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
index 12e16629a5b6..e2bc0ddf062c 100644
--- a/pkgs/by-name/st/stalwart_1/webui.nix
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.0.5";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3kOGg3RGSJeGK4/hX/yxSPcpOs7VhyYCtC7HwuKlk/U=";
+    hash = "sha256-lNyU74O807vdQ0oNYU1PdqdxzNZAl/dU9j6buFCo7C4=";
   };
 
-  npmDepsHash = "sha256-AOgnRg8lcNvQUm7kAgdPKgttBj78pUz0oFU26C/7Z6A=";
+  npmDepsHash = "sha256-j9HR3oeJUJBlnAOS4e1pCN6ADmmJHonstrO2y09RyEc=";
   __structuredAttrs = true;
 
   env = {
