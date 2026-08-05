From: "gamebeaker" <play4freenew@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add mimetypes
Date: Wed, 05 Aug 2026 22:37:46 +0000
Message-ID: <549700.patch.b36e42d7f8a8@nixpkgs.nixlore.dev>
In-Reply-To: <549700@nixpkgs.nixlore.dev>
References: <549700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549700/commits/b36e42d7f8a85cb0e5cc07b750b9f4ef8659b34e
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 78c0cb0b3d73..61a7e73570e6 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -229,6 +229,11 @@ stdenv.mkDerivation (
           "Development"
           "IDE"
         ];
+        mimeTypes = [
+          "application/x-code-workspace"
+          "text/plain"
+          "inode/directory"
+        ];
         keywords = [ "vscode" ];
         actions.new-empty-window = {
           name = "New Empty Window";
