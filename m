From: "ezratweaver" <ezratweaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adw-bluetooth: 1.1.2 -> 1.2.0
Date: Tue, 29 Sep 2026 23:38:12 +0000
Message-ID: <568433.patch.225aa7f39aec@nixpkgs.nixlore.dev>
In-Reply-To: <568433@nixpkgs.nixlore.dev>
References: <568433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568433/commits/225aa7f39aec3e929340e66c702dafb26d0bd107
X-GitHub-Login: ezratweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adw-bluetooth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
index a9806c1918b4..72ac45ef1a5b 100644
--- a/pkgs/by-name/ad/adw-bluetooth/package.nix
+++ b/pkgs/by-name/ad/adw-bluetooth/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "ezratweaver";
     repo = "adw-bluetooth";
     tag = version;
-    hash = "sha256-0rySzx03KeKeqtl0yrbnj/tVbpVPBAKDz+1qLQ5kZRc=";
+    hash = "sha256-UQg2pEmRfTOt6QKdiL1Z86SeGYJ/zZ4XM09l7F/4+UU=";
   };
 
   daemon = buildGoModule {
