From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svxlink: 26.05.1 -> 26.05.2
Date: Fri, 09 Oct 2026 20:10:06 +0000
Message-ID: <572230.patch.0ed26bdda1c9@nixpkgs.nixlore.dev>
In-Reply-To: <572230@nixpkgs.nixlore.dev>
References: <572230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572230/commits/0ed26bdda1c97077da0ab2fabfa9a29a2cd32594
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svxlink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
index 9f16bf326f39..6b78e2eab350 100644
--- a/pkgs/by-name/sv/svxlink/package.nix
+++ b/pkgs/by-name/sv/svxlink/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svxlink";
-  version = "26.05.1";
+  version = "26.05.2";
 
   src = fetchFromGitHub {
     owner = "sm0svx";
     repo = "svxlink";
     tag = finalAttrs.version;
-    hash = "sha256-qpIVMERl+mZIRf90CVSRitlqnZrXPXgFDLErFnejfNc=";
+    hash = "sha256-I0mTCoXDcOUL6+dgqyHIXs2WlGkZp+JV8IytL+e1Ocg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
