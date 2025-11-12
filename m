From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Remove `fetchpatch` from inputs
Date: Wed, 12 Nov 2025 17:49:14 +0000
Message-ID: <460992.patch.9d6875112132@nixpkgs.nixlore.dev>
In-Reply-To: <460992@nixpkgs.nixlore.dev>
References: <460992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460992/commits/9d68751121320d418b6a5195eb5ed53d8c1b66d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up from @SuperSandro2000's comment in
https://github.com/NixOS/nixpkgs/pull/450036#discussion_r2518229289.

This commit removes `fetchpatch` from the Buildstream package inputs, as
patches were all removed in
https://github.com/NixOS/nixpkgs/pull/450036.

(cherry picked from commit 60d834c9d410827ac99ca6d549ea131d1b2fde81)
---
 pkgs/by-name/bu/buildstream/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 47c84a04cdc3..a1fd0653e0ad 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch,
 
   # buildInputs
   buildbox,
