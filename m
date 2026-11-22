From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomb: 2.13 -> 2.13.0
Date: Sun, 22 Nov 2026 00:22:39 +0000
Message-ID: <591531.patch.11c21d29b83b@nixpkgs.nixlore.dev>
In-Reply-To: <591531@nixpkgs.nixlore.dev>
References: <591531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591531/commits/11c21d29b83b3b1792887464751ea72d58abe71c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index e2aba627c691..3c3a621a1f88 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -44,7 +44,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomb";
-  version = "2.13";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "dyne";
