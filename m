From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php85: 8.5.2 -> 8.5.3
Date: Thu, 12 Feb 2026 22:03:25 +0000
Message-ID: <489938.patch.1625e9d66f89@nixpkgs.nixlore.dev>
In-Reply-To: <489938@nixpkgs.nixlore.dev>
References: <489938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489938/commits/1625e9d66f8947c2f92208ff605f890e9a472d60
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.5.nix b/pkgs/development/interpreters/php/8.5.nix
index bf44a1aad7b7..6eecaf1b72cd 100644
--- a/pkgs/development/interpreters/php/8.5.nix
+++ b/pkgs/development/interpreters/php/8.5.nix
@@ -4,8 +4,8 @@ let
   base = callPackage ./generic.nix (
     _args
     // {
-      version = "8.5.2";
-      hash = "sha256-9+/ezMOoELGJIGkjBlNrmaO6hmENvQeVopbPd9P7OgY=";
+      version = "8.5.3";
+      hash = "sha256-/F7KvBg862TZ/KPc04e9KbK2dEgyavmY/eADEkkWgjs=";
     }
   );
 in
