From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroad: set pname and version instead of name
Date: Thu, 22 Jan 2026 07:23:19 +0000
Message-ID: <482574.patch.59539a0d5226@nixpkgs.nixlore.dev>
In-Reply-To: <482574@nixpkgs.nixlore.dev>
References: <482574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482574/commits/59539a0d522649235391f3792008f3db6f4436f0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroad/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeroad/package.nix b/pkgs/by-name/ze/zeroad/package.nix
index b07405b7ec72..68fdc993daff 100644
--- a/pkgs/by-name/ze/zeroad/package.nix
+++ b/pkgs/by-name/ze/zeroad/package.nix
@@ -8,7 +8,8 @@
 assert zeroad-unwrapped.version == zeroad-data.version;
 
 buildEnv {
-  name = "zeroad-${zeroad-unwrapped.version}";
+  pname = "zeroad";
+  inherit (zeroad-unwrapped) version;
 
   nativeBuildInputs = [ makeWrapper ];
 
