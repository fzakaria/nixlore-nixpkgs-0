From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdist: enable structuredAttrs
Date: Sat, 10 Oct 2026 21:53:05 +0000
Message-ID: <572611.patch.53a2c1f78c52@nixpkgs.nixlore.dev>
In-Reply-To: <572611@nixpkgs.nixlore.dev>
References: <572611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572611/commits/53a2c1f78c52aa112058a118e93c1c59a1a8eeee
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdist/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cd/cdist/package.nix b/pkgs/by-name/cd/cdist/package.nix
index 6da2bdf4608e..611fbbb357b8 100644
--- a/pkgs/by-name/cd/cdist/package.nix
+++ b/pkgs/by-name/cd/cdist/package.nix
@@ -15,6 +15,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "doc"
   ];
 
+  __structuredAttrs = true;
+
   src = fetchFromGitea {
     domain = "code.ungleich.ch";
     owner = "ungleich-public";
