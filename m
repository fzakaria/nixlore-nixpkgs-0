From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb-tune: 0.19.0 -> 0.19.1
Date: Tue, 10 Nov 2026 19:04:41 +0000
Message-ID: <586327.patch.0063d3072a54@nixpkgs.nixlore.dev>
In-Reply-To: <586327@nixpkgs.nixlore.dev>
References: <586327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586327/commits/0063d3072a541417bb63ac4765e4c4634b4a79e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timescaledb-tune/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timescaledb-tune/package.nix b/pkgs/by-name/ti/timescaledb-tune/package.nix
index 4ae2ba0ff2ba..5f2d56961457 100644
--- a/pkgs/by-name/ti/timescaledb-tune/package.nix
+++ b/pkgs/by-name/ti/timescaledb-tune/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "timescaledb-tune";
-  version = "0.19.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb-tune";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3jsRI/ZuFNxjDfRzWQWclUiuC2qrxtUxJ0gcmXXQLUw=";
+    sha256 = "sha256-fQx+c6kdA8we1hrlIhiQjxOGKSbHqjWzNWLxX7xT3dU=";
   };
 
-  vendorHash = "sha256-7u3eceVDnzjhGguijJXbm40qyCPO/Q101Zr5vEcGEqs=";
+  vendorHash = "sha256-S48WxFXxuKz7gp+a7I8l2UKBxQ1AAs9VAxv6l0YnRhg=";
 
   ldflags = [
     "-s"
