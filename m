From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] lasuite-drive: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:36 +0000
Message-ID: <571869.patch.c6f6f7ef0db9@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/c6f6f7ef0db942a5f4d2f3c0f3925308e6f9d516
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-drive/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 59d643744213..a823705a76f3 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -148,8 +148,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     };
   };
 
-  __structuredAttrs = true;
-
   meta = meta // {
     description = "A collaborative file sharing and document management platform that scales. Built with Django and React. Opensource alternative to Sharepoint or Google Drive";
     mainProgram = "drive";
