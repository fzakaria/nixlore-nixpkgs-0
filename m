From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-burnin: 0.4.4 -> 0.4.5
Date: Sat, 07 Nov 2026 10:08:48 +0000
Message-ID: <584364.patch.153e5a9538fc@nixpkgs.nixlore.dev>
In-Reply-To: <584364@nixpkgs.nixlore.dev>
References: <584364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584364/commits/153e5a9538fc2e64273c96c0299c71c8eb8e7a25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index 51cb796b0207..e89235fa5435 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -8,14 +8,14 @@
 # TODO: switch back to python3Packages once typish supports Python 3.14
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-burnin";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-burnin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZHc9qhOZE8fv/oj0bHGTyncZNT1mJtk1pFAPCRY4TtE=";
+    hash = "sha256-0eNeoLldVWiHUUND72TgpJ1gRq0Oxex7oFs2XVZsbeI=";
   };
 
   build-system = with python313Packages; [
