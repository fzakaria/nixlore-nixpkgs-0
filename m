From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lukesmithxyz-bible-kjv: Fix invalid unstable version scheme
Date: Thu, 20 Aug 2026 23:16:30 +0000
Message-ID: <554858.patch.c1c78d0dd5f2@nixpkgs.nixlore.dev>
In-Reply-To: <554858@nixpkgs.nixlore.dev>
References: <554858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554858/commits/c1c78d0dd5f2de3b352a55b06ff53a36524159f0
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
index abe6397f68e7..c1fa03dc8795 100644
--- a/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "lukesmithxyz-bible-kjv";
-  version = "unstable-2022-06-01";
+  version = "0-unstable-2022-06-01";
 
   src = fetchFromGitHub {
     owner = "lukesmithxyz";
