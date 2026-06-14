From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] fetchFromGitProvider: Fix fetchFromGitHub leftovers in comments
Date: Sun, 14 Jun 2026 16:08:47 +0000
Message-ID: <531707.patch.6fe15aaa7751@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/6fe15aaa775141c5bf583513234be14546d5b646
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitprovider/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 494a68f7c8de..8815d5fbf828 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -5,9 +5,9 @@
   fetchzip,
 }@args:
 let
-  # Here defines fetchFromGitHub arguments that determines useFetchGit,
+  # Here defines fetchFromGitProvider arguments that determines useFetchGit,
   # The attribute value is their default values.
-  # As fetchFromGitHub prefers fetchzip for hash stability,
+  # As fetchFromGitProvider prefers fetchzip for hash stability,
   # `defaultFetchGitArgs` attributes should lead to `useFetchGit = false`.
   useFetchGitArgsDefault = {
     deepClone = false;
