From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] regal: set pname
Date: Sun, 01 Feb 2026 23:09:58 +0000
Message-ID: <486081.patch.d6a442ed8c0b@nixpkgs.nixlore.dev>
In-Reply-To: <486081@nixpkgs.nixlore.dev>
References: <486081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486081/commits/d6a442ed8c0b405cf8be98e7143078dd8200aa46
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/regal/package.nix b/pkgs/by-name/re/regal/package.nix
index 3f312c59747f..9e5e6b6474a0 100644
--- a/pkgs/by-name/re/regal/package.nix
+++ b/pkgs/by-name/re/regal/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildGoModule rec {
-  name = "regal";
+  pname = "regal";
   version = "0.38.1";
 
   src = fetchFromGitHub {
