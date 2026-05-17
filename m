From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] haskellPackages.http-api-data: allow QuickCheck 2.16
Date: Sun, 17 May 2026 12:36:17 +0000
Message-ID: <521243.patch.a9c7731b3694@nixpkgs.nixlore.dev>
In-Reply-To: <521243@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243/commits/a9c7731b369483e143bd28a2a177f3936cb2eb6f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff649157ab91..ccb33f5308f5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1524,6 +1524,10 @@ with haskellLib;
   # https://github.com/jaspervdj/psqueues/issues/67
   psqueues = doJailbreak super.psqueues;
 
+  # 2026-05-17: allow QuickCheck 2.16
+  # https://github.com/fizruk/http-api-data/issues/157
+  http-api-data = doJailbreak super.http-api-data;
+
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
