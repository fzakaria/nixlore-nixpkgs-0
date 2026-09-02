From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emptyDirectory: enable strictDeps, enable structuredAttrs
Date: Wed, 02 Sep 2026 11:35:57 +0000
Message-ID: <559110.patch.ef75e923afce@nixpkgs.nixlore.dev>
In-Reply-To: <559110@nixpkgs.nixlore.dev>
References: <559110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559110/commits/ef75e923afce71be1e6e064169a3b257380bfceb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index c67e08648ca4..10700adae3c9 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1097,5 +1097,7 @@ rec {
     outputHashMode = "recursive";
     outputHash = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
     preferLocalBuild = true;
+    strictDeps = true;
+    __structuredAttrs = true;
   } "mkdir $out";
 }
