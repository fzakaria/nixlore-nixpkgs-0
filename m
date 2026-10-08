From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] micro: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:27 +0000
Message-ID: <571819.patch.5d298453d088@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/5d298453d088691284fafbf6edccbcd155d05012
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index 9515b2c9fe69..879ad1858170 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -50,8 +50,6 @@ let
         "-X ${t}/util.CommitHash=${self.src.rev}"
       ];
 
-    strictDeps = true;
-
     preBuild = ''
       GOOS= GOARCH= go generate ./runtime
     '';
