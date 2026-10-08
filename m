From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] imapdedup: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:24 +0000
Message-ID: <571869.patch.96ffac38b0dc@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/96ffac38b0dca8772fde6ec09c63396948ef3214
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapdedup/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
index 5b0fc3e35304..34a3a01f5e96 100644
--- a/pkgs/by-name/im/imapdedup/package.nix
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -8,8 +8,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.5";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "quentinsf";
     repo = "IMAPdedup";
