From: "Mateusz Kubica" <mw.kubica@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-dash: update homepage
Date: Wed, 10 Sep 2025 17:18:12 +0000
Message-ID: <441827.patch.dfc5b1646286@nixpkgs.nixlore.dev>
In-Reply-To: <441827@nixpkgs.nixlore.dev>
References: <441827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441827/commits/dfc5b164628665687913f8fa0a9b43a8357608d5
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-dash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
index 71c1b6f0249f..e56a7c2f369c 100644
--- a/pkgs/by-name/gh/gh-dash/package.nix
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
   meta = {
     changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/${src.rev}";
     description = "Github Cli extension to display a dashboard with pull requests and issues";
-    homepage = "https://github.com/dlvhdr/gh-dash";
+    homepage = "https://www.gh-dash.dev";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ amesgen ];
     mainProgram = "gh-dash";
