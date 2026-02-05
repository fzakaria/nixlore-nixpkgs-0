From: "Tobias Frischmann" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] drawy: 1.0.2 -> 1.1.0
Date: Thu, 05 Feb 2026 16:52:23 +0000
Message-ID: <487343.patch.6f8edc32f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/6f8edc32f7b859a5f3345a25a3e2d3666a259f3c
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
index 8b38a0af1e16..02234ee7f61e 100644
--- a/pkgs/by-name/dr/drawy/package.nix
+++ b/pkgs/by-name/dr/drawy/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawy";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "drawy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lFI4q5/RKA49rcI2iSJuwYfShgOjM+EAfXM+5ZSG8SA=";
+    hash = "sha256-7eINJjzG7tQGfoUpDsNbhoLexpj5lL6e/qeEhkeMW2g=";
   };
 
   __structuredAttrs = true;
