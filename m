From: "Nina Fromm" <nina.fromm@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.12.0 -> 5.13.0
Date: Sat, 05 Sep 2026 13:32:23 +0000
Message-ID: <560208.patch.cbf644fa4759@nixpkgs.nixlore.dev>
In-Reply-To: <560208@nixpkgs.nixlore.dev>
References: <560208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560208/commits/cbf644fa475983c8fa228293c95d7d83d8dadb52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No major or breaking changes. No manual steps needed during updates.

Changelog: https://matomo.org/changelog/matomo-5-13-0/
(cherry picked from commit 2e59d4eed8a69ed18601c5a993dac5bd72ed0231)
---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 6315cfc0bd2e..64c9576ab3c3 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.12.0";
+  version = "5.13.0";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yiQUXb9yGgJ8PFOL1tyXtXEmgCviaqCtN0DwxKcGZV0=";
+    hash = "sha256-KHf4zk2pPrjSAvEN9f0m3jmlekgc8KnZGvXY49vziPs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
