From: "samfundev" <samdinner@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix duplicate icons
Date: Fri, 13 Feb 2026 19:24:42 +0000
Message-ID: <490194.patch.f2c0ee33961f@nixpkgs.nixlore.dev>
In-Reply-To: <490194@nixpkgs.nixlore.dev>
References: <490194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490194/commits/f2c0ee33961f1ac5c522f7713ad0a9b1ad52ed62
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5b318c759ea6..8215bf9e7c05 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -226,7 +226,6 @@ stdenv.mkDerivation (
         exec = executableName + " --open-url %U";
         icon = iconName;
         startupNotify = true;
-        startupWMClass = shortName;
         categories = [
           "Utility"
           "TextEditor"
