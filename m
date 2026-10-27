From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] aws-ofi-nccl: 1.21.1 -> 1.22.0
Date: Tue, 27 Oct 2026 21:51:10 +0000
Message-ID: <579809.patch.827ba6400270@nixpkgs.nixlore.dev>
In-Reply-To: <579809@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809/commits/827ba6400270f6949822be41ddfff36bc737f16a
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/aws-ofi-nccl/releases/tag/v1.22.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 8dcbe39f09ba..14f05f923d35 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-ofi-nccl";
-  version = "1.21.1";
+  version = "1.22.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-ofi-nccl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-foer3lY1VeiJrIHTiwXhYEjWARTGjs9bpjFgK2k9L7I=";
+    hash = "sha256-jnT8V4KHixUJ8EKwQydC3suVejLJ1GbRx6iLSBPLfR8=";
   };
 
   nativeBuildInputs = [
