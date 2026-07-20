From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusee-nano: fix version scheme
Date: Mon, 20 Jul 2026 10:54:52 +0000
Message-ID: <543810.patch.359f71bd9cff@nixpkgs.nixlore.dev>
In-Reply-To: <543810@nixpkgs.nixlore.dev>
References: <543810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543810/commits/359f71bd9cffbe43068e43ec830d53fd9ae215ee
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusee-nano/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fu/fusee-nano/package.nix b/pkgs/by-name/fu/fusee-nano/package.nix
index ca75ded59699..1891849b726f 100644
--- a/pkgs/by-name/fu/fusee-nano/package.nix
+++ b/pkgs/by-name/fu/fusee-nano/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "fusee-nano";
-  version = "unstable-2023-05-17";
+  version = "0.5.3-unstable-2023-05-17";
 
   src = fetchFromGitHub {
     owner = "DavidBuchanan314";
