From: "Pier" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sysd-manager: init at 2.20.10
Date: Tue, 11 Aug 2026 19:50:35 +0000
Message-ID: <551594.patch.af782b680a3c@nixpkgs.nixlore.dev>
In-Reply-To: <551594@nixpkgs.nixlore.dev>
References: <551594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551594/commits/af782b680a3cd300a13525cfdda8dd5ee798b6ac
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/sy/sysd-manager/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
index 6ba4962c423e..91127d3a567c 100644
--- a/pkgs/by-name/sy/sysd-manager/package.nix
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -17,7 +17,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sysd-manager";
   version = "2.20.10";
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "plrigaux";
