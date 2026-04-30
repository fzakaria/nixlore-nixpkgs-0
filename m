From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] mystmd: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:46 +0000
Message-ID: <514908.patch.3b5bc74654af@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/3b5bc74654aff67f2d4b05fe2c3b639f339fc00a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mystmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index 841338014853..3a956e647590 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -12,7 +12,7 @@ buildNpmPackage rec {
   version = "1.3.18";
 
   src = fetchFromGitHub {
-    owner = "executablebooks";
+    owner = "jupyter-book";
     repo = "mystmd";
     rev = "mystmd@${version}";
     hash = "sha256-20Cxs4ib7xRn4UC9ShiQ+KnyrTCmW/vII7QN9BObY78=";
@@ -40,8 +40,8 @@ buildNpmPackage rec {
 
   meta = {
     description = "Command line tools for working with MyST Markdown";
-    homepage = "https://github.com/executablebooks/mystmd";
-    changelog = "https://github.com/executablebooks/mystmd/blob/${src.rev}/packages/myst-cli/CHANGELOG.md";
+    homepage = "https://github.com/jupyter-book/mystmd";
+    changelog = "https://github.com/jupyter-book/mystmd/blob/${src.rev}/packages/myst-cli/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "myst";
