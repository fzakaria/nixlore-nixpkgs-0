From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-tools: 1.9 -> 1.10
Date: Wed, 28 Oct 2026 00:44:39 +0000
Message-ID: <579868.patch.558b9283ac6d@nixpkgs.nixlore.dev>
In-Reply-To: <579868@nixpkgs.nixlore.dev>
References: <579868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579868/commits/558b9283ac6d7b5cf83bcb9629fc02cb18b9b2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-tools/package.nix b/pkgs/by-name/ss/ssh-tools/package.nix
index b44874cfc1ab..ec1200cebfd1 100644
--- a/pkgs/by-name/ss/ssh-tools/package.nix
+++ b/pkgs/by-name/ss/ssh-tools/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ssh-tools";
-  version = "1.9";
+  version = "1.10";
 
   src = fetchFromCodeberg {
     owner = "vaporup";
     repo = "ssh-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZMjpc2zjvuLJES5ixEHvo7oAx1JGzy60LzN09Ykn/54=";
+    hash = "sha256-eOwBvw4jtJnmm0eXIenntYpZzo+HsZHVOwoL5u3+/Cg=";
   };
 
   vendorHash = "sha256-GSFhz3cIRl4XUA18HUeUkrw+AJyOkU3ZrZKYTGsWbug=";
