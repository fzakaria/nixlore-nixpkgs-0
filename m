From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] gnome-graphs: 1.8.4 -> 1.8.7
Date: Sun, 29 Mar 2026 10:56:43 +0000
Message-ID: <504662.patch.87094dea4ff7@nixpkgs.nixlore.dev>
In-Reply-To: <504662@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662/commits/87094dea4ff7aa898f7bd620ddcd4c0b28c911e6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34f04df716b2894fb8cb15f4bebc1e24bb484dab)
---
 pkgs/by-name/gn/gnome-graphs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-graphs/package.nix b/pkgs/by-name/gn/gnome-graphs/package.nix
index 1fe09fa0f475..40d6595b319b 100644
--- a/pkgs/by-name/gn/gnome-graphs/package.nix
+++ b/pkgs/by-name/gn/gnome-graphs/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-graphs";
-  version = "1.8.4";
+  version = "1.8.7";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "Graphs";
     rev = "v${version}";
-    hash = "sha256-up4Hv2gndekDQzEnf7kkskDyRGJ/mqEji7dsuLgnUVI=";
+    hash = "sha256-nMcpsYW8/WdCKmHnsObAWhDeo7+1vqBGTTXteh6jBus=";
   };
 
   nativeBuildInputs = [
