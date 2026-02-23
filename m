From: =?utf-8?q?Cyryl_P=C5=82otnicki?= <cyplo@cyplo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codespelunker: 2.0.0 -> 3.0.0
Date: Mon, 23 Feb 2026 09:45:48 +0000
Message-ID: <493259.patch.c6e2ad1ef3b7@nixpkgs.nixlore.dev>
In-Reply-To: <493259@nixpkgs.nixlore.dev>
References: <493259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493259/commits/c6e2ad1ef3b733821d14912fa3a6c1534c2ce6b9
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codespelunker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codespelunker/package.nix b/pkgs/by-name/co/codespelunker/package.nix
index 9ee29d176198..016da6473715 100644
--- a/pkgs/by-name/co/codespelunker/package.nix
+++ b/pkgs/by-name/co/codespelunker/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "codespelunker";
-  version = "2.0.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "boyter";
     repo = "cs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-knsEEpmBuFO5UkUenjVilSg8h+MMGnmbDX0DrAlg98s=";
+    hash = "sha256-iRp5H+lZXks3MUxA1v/ZLMJnh/4T2KljOCylBcL05yc=";
   };
 
   vendorHash = null;
