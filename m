From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pkgs: enable structuredAttrs
Date: Tue, 27 Oct 2026 00:47:43 +0000
Message-ID: <579466.patch.c40a9deb3ce7@nixpkgs.nixlore.dev>
In-Reply-To: <579466@nixpkgs.nixlore.dev>
References: <579466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579466/commits/c40a9deb3ce73eea3affceda47db1f22911a2ac2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pkgs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
index 201303ad3574..1f4a65fe1a21 100644
--- a/pkgs/by-name/gi/git-pkgs/package.nix
+++ b/pkgs/by-name/gi/git-pkgs/package.nix
@@ -9,6 +9,8 @@ buildGoModule rec {
   pname = "git-pkgs";
   version = "0.21.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "git-pkgs";
     repo = "git-pkgs";
