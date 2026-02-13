From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rqbit: Remove doCheck to enable checkPhase
Date: Fri, 13 Feb 2026 22:21:39 +0000
Message-ID: <490240.patch.2292974d37f1@nixpkgs.nixlore.dev>
In-Reply-To: <490240@nixpkgs.nixlore.dev>
References: <490240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490240/commits/2292974d37f19035009198c61b1fad3abe3d4f51
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index ff5c516cbbb4..dfc9286e646b 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -62,8 +62,6 @@ rustPlatform.buildRustPackage {
     rm crates/librqbit/build.rs
   '';
 
-  doCheck = false;
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
