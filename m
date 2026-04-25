From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: remove rotten default value comment for `fsType`
Date: Sat, 25 Apr 2026 21:32:08 +0000
Message-ID: <513481.patch.505af79a4cea@nixpkgs.nixlore.dev>
In-Reply-To: <513481@nixpkgs.nixlore.dev>
References: <513481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513481/commits/505af79a4ceaba6360108f0b9ca540a1af9cb189
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of
http://github.com/nixos/nixpkgs/commit/f8ed5f30c0d34714c4e82b221e083a83c0e5f0f5,
there is no longer a default value for `fsType`.
---
 nixos/modules/tasks/filesystems.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index f84807613464..c2798d38ac02 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -357,8 +357,7 @@ in
         entry in the list is an attribute set with the following fields:
         `mountPoint`, `device`,
         `fsType` (a file system type recognised by
-        {command}`mount`; defaults to
-        `"auto"`), and `options`
+        {command}`mount`), and `options`
         (the mount options passed to {command}`mount` using the
         {option}`-o` flag; defaults to `[ "defaults" ]`).
 
