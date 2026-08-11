From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive{Small,Full,Basic,...}: set pname and version instead of name
Date: Tue, 11 Aug 2026 08:11:48 +0000
Message-ID: <551386.patch.9f112ba0597d@nixpkgs.nixlore.dev>
In-Reply-To: <551386@nixpkgs.nixlore.dev>
References: <551386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551386/commits/9f112ba0597dffd5957a767a1db073d07217235a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 7cb7b5668850..d3a27bd9dbf8 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -444,7 +444,7 @@ lib.fix (
     in
     {
 
-      inherit name;
+      inherit pname version;
 
       # remove fake derivations (without 'outPath') to avoid undesired build dependencies
       paths =
