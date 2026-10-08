From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] getsploit: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:07 +0000
Message-ID: <571869.patch.f4dc256d01a9@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/f4dc256d01a9de692f0c9182d15095acbec54fc2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getsploit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/getsploit/package.nix b/pkgs/by-name/ge/getsploit/package.nix
index ed0d86306dce..3a313b42c0bb 100644
--- a/pkgs/by-name/ge/getsploit/package.nix
+++ b/pkgs/by-name/ge/getsploit/package.nix
@@ -11,8 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "3.0.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "vulnersCom";
     repo = "getsploit";
