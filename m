From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker-credential-helpers: 0.9.9 -> 0.9.12
Date: Fri, 23 Oct 2026 09:30:38 +0000
Message-ID: <577730.patch.58f864ed9e5e@nixpkgs.nixlore.dev>
In-Reply-To: <577730@nixpkgs.nixlore.dev>
References: <577730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577730/commits/58f864ed9e5ea5d85389436bed32b8ea63d42bc1
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/docker-credential-helpers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-helpers/package.nix b/pkgs/by-name/do/docker-credential-helpers/package.nix
index c46f352cbf1b..c7cf6e8a2ea1 100644
--- a/pkgs/by-name/do/docker-credential-helpers/package.nix
+++ b/pkgs/by-name/do/docker-credential-helpers/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "docker-credential-helpers";
-  version = "0.9.9";
+  version = "0.9.12";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "docker-credential-helpers";
     tag = "v${version}";
-    hash = "sha256-qrcAMuQxAZE+F5xyTbaUFo4qVDqV/WMS9cO+Vsn7zU8=";
+    hash = "sha256-s0tsJz0hTO+uqNEVp4Itr7THWrBK/6swn1I5GQskp+Q=";
   };
 
   vendorHash = null;
