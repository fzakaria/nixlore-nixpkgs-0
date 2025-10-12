From: "Georgi Ivanov" <geflex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hash as per the validation
Date: Sun, 12 Oct 2025 21:52:48 +0000
Message-ID: <451475.patch.37e49a50783b@nixpkgs.nixlore.dev>
In-Reply-To: <451475@nixpkgs.nixlore.dev>
References: <451475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451475/commits/37e49a50783b28903188fcef4ca1a588dab8cb89
X-GitHub-Login: gflex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colima/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index bdbc3599ff74..5ab0b0f2fee5 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
     owner = "abiosoft";
     repo = "colima";
     tag = "v${version}";
-    hash = "sha256-H+hWmhj1raZun7oqDa2p/F1CEEdSzBFDaSSnNByM+Kw=";
+    hash = "sha256-oRhpABYyP4T6kfmvJ4llPXcXWrSbxU7uUfvXQhm2huc=";
     # We need the git revision
     leaveDotGit = true;
     postFetch = ''
