From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpython: whitelist allowedReferenceNames in interpreter override
Date: Tue, 29 Sep 2026 03:55:16 +0000
Message-ID: <568107.patch.04592eaca981@nixpkgs.nixlore.dev>
In-Reply-To: <568107@nixpkgs.nixlore.dev>
References: <568107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568107/commits/04592eaca981bad50e6d92d05cf9ae52f0a4631e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7e280d949681086ee1c1edc14b579ad746cf349)
---
 pkgs/development/interpreters/python/cpython/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 35a356e30a30..d237da1b5a65 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -189,6 +189,7 @@ let
           "null"
         ])
         || n == "packageOverrides"
+        || n == "allowedReferenceNames"
       ) inputs;
       override =
         attr:
