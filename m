From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php85: 8.5.2 -> 8.5.3
Date: Fri, 13 Feb 2026 12:27:42 +0000
Message-ID: <490097.patch.a99671cc22f4@nixpkgs.nixlore.dev>
In-Reply-To: <490097@nixpkgs.nixlore.dev>
References: <490097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490097/commits/a99671cc22f4700199a11623421314562b645c13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1625e9d66f8947c2f92208ff605f890e9a472d60)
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
