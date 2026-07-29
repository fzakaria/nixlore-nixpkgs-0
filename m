From: "Chloe A" <chloe@sapphic.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chiri: migrate pnpm fetcher to version 4
Date: Wed, 29 Jul 2026 14:25:49 +0000
Message-ID: <547104.patch.3ead6ad047eb@nixpkgs.nixlore.dev>
In-Reply-To: <547104@nixpkgs.nixlore.dev>
References: <547104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547104/commits/3ead6ad047eb83241cfbbb9c76ce39db117ffc23
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport only the Chiri portion of upstream commit 936870572e980ba434821e847f3c50406478c8b9.

(cherry picked from commit 936870572e980ba434821e847f3c50406478c8b9)
---
 pkgs/by-name/ch/chiri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index 86cc50a708bb..ffa912d6876d 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -55,8 +55,8 @@ rustPlatform.buildRustPackage (
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       pnpm = pnpm-patched;
-      hash = "sha256-dxfoo5Ajjt7zUsdQojXhePHp0K2itpdjequvGqqnZ7k=";
-      fetcherVersion = 3;
+      hash = "sha256-1S1XR/E611LGivXpIK0kvkvXWPNqDzvFKPT7a1Qu1zg=";
+      fetcherVersion = 4;
     };
 
     nativeBuildInputs = [
