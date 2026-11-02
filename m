From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stalwart_1_0.webui: 2.0.0 -> 2.0.5
Date: Mon, 02 Nov 2026 18:41:47 +0000
Message-ID: <582349.patch.e62b413a2f8c@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349/commits/e62b413a2f8c98881efbf9e0a94857d1353fa1a5
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/webui/compare/v2.0.0...v2.0.5
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.0.5
---
 pkgs/by-name/st/stalwart_1_0/webui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1_0/webui.nix b/pkgs/by-name/st/stalwart_1_0/webui.nix
index 1f897bd16127..1c9e38c263f0 100644
--- a/pkgs/by-name/st/stalwart_1_0/webui.nix
+++ b/pkgs/by-name/st/stalwart_1_0/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.0.0";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aV88bOi9zInbxm0dttDWW+2R44QvqeG/NnNwlurbZjY=";
+    hash = "sha256-3kOGg3RGSJeGK4/hX/yxSPcpOs7VhyYCtC7HwuKlk/U=";
   };
 
-  npmDepsHash = "sha256-OUnppxKgBmTmzwc4VKuzcYQR7K3aLE3hTbl3zEPyr9Q=";
+  npmDepsHash = "sha256-AOgnRg8lcNvQUm7kAgdPKgttBj78pUz0oFU26C/7Z6A=";
   __structuredAttrs = true;
 
   env = {
