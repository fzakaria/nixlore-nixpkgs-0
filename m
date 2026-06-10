From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] termtekst: use tag and hash
Date: Wed, 10 Jun 2026 14:33:16 +0000
Message-ID: <530386.patch.9a0fa17750f2@nixpkgs.nixlore.dev>
In-Reply-To: <530386@nixpkgs.nixlore.dev>
References: <530386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530386/commits/9a0fa17750f26f16ca290e344dd0eb494394fd20
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termtekst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termtekst/package.nix b/pkgs/by-name/te/termtekst/package.nix
index 105d9fc98aa4..619971dbecca 100644
--- a/pkgs/by-name/te/termtekst/package.nix
+++ b/pkgs/by-name/te/termtekst/package.nix
@@ -15,8 +15,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "zevv";
     repo = "termtekst";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1gm7j5d49a60wm7px82b76f610i8pl8ccz4r6qsz90z4mp3lyw9b";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K3FPx63kg/Q1Npl8xhC9KIJgnDlLoH5P5cCoRFqRp74=";
   };
 
   dependencies = with python3Packages; [
