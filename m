From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: bind /etc/xdg/
Date: Sun, 05 Oct 2025 15:39:56 +0000
Message-ID: <448888.patch.df7680b3b564@nixpkgs.nixlore.dev>
In-Reply-To: <448888@nixpkgs.nixlore.dev>
References: <448888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448888/commits/df7680b3b564e08d87956ed20df3f971c2fdfb49
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a66f84ecac2b..2b4927b21eba 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (
 
         extraBwrapArgs = [
           "--bind-try /etc/nixos/ /etc/nixos/"
+          "--ro-bind-try /etc/xdg/ /etc/xdg/"
         ];
 
         # symlink shared assets, including icons and desktop entries
