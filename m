From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-with-extensions: set pname, version
Date: Thu, 05 Feb 2026 19:25:57 +0000
Message-ID: <487395.patch.da30bd5f29d6@nixpkgs.nixlore.dev>
In-Reply-To: <487395@nixpkgs.nixlore.dev>
References: <487395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487395/commits/da30bd5f29d6ea06d8acb5ccd98e70bc47f782cb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/editors/vscode/with-extensions.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 5097d177d624..c5794101e123 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -73,6 +73,8 @@ in
 
 runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}"
   {
+    pname = wrappedPkgName;
+    version = wrappedPkgVersion;
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ vscode ];
     dontPatchELF = true;
