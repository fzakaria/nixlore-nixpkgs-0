From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: chore: remove unnecessary set update
Date: Thu, 18 Dec 2025 09:15:35 +0000
Message-ID: <471933.patch.ae8ebfbd4242@nixpkgs.nixlore.dev>
In-Reply-To: <471933@nixpkgs.nixlore.dev>
References: <471933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471933/commits/ae8ebfbd4242edd71dfe8daa8f3da8d30328772e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport commit 353eec600b300fa8e6b67bf8ff14d7f38ab1cdf5

Not-cherry-picked-because:
A global formatting happened between Nixpkgs 25.05-25.11.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index bca6a7b9b364..ecee2e2383b9 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -406,8 +406,6 @@ let
 
       passthru = {
         inherit disabled;
-      }
-      // {
         updateScript =
           let
             filename = head (splitString ":" finalAttrs.finalPackage.meta.position);
