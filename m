From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] templ: 0.3.960 -> 0.3.977
Date: Fri, 16 Jan 2026 18:53:56 +0000
Message-ID: <480784.patch.c9180a41fc79@nixpkgs.nixlore.dev>
In-Reply-To: <480784@nixpkgs.nixlore.dev>
References: <480784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480784/commits/c9180a41fc79b8f45f54099e12597ac8ec7f21ac
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version 0.3.977.

included changelog:

https://github.com/a-h/templ/releases/tag/v0.3.977
---
 pkgs/by-name/te/templ/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/templ/package.nix b/pkgs/by-name/te/templ/package.nix
index 8e7202fa05aa..e15296288815 100644
--- a/pkgs/by-name/te/templ/package.nix
+++ b/pkgs/by-name/te/templ/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "templ";
-  version = "0.3.960";
+  version = "0.3.977";
 
   src = fetchFromGitHub {
     owner = "a-h";
     repo = "templ";
     rev = "v${version}";
-    hash = "sha256-GCbqaRC9KipGdGfgnGjJu04/rJlg+2lgi2vluP05EV4=";
+    hash = "sha256-KABEveISMy31B4kXoYY5IwFouoI4L9Jco5qMcnpeL2s=";
   };
 
   vendorHash = "sha256-pVZjZCXT/xhBCMyZdR7kEmB9jqhTwRISFp63bQf6w5A=";
