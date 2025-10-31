From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] xla: update deps hash for bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:41 +0000
Message-ID: <457326.patch.0db71539f9af@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/0db71539f9af001edc32ab1e1ff9ae15a6e25e7a
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xl/xla/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index be6613dc87a7..d3cf842d2009 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -291,7 +291,7 @@ in
 
     sha256 =
       {
-        cpu.x86_64-linux = "sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=";
+        cpu.x86_64-linux = "sha256-txFSc68BkaHhF71IFs5ZTUnuedwH1uD0LYVdP43XeuQ=";
         # This hash covers the selected manifests, not cudaCapabilities. Alternate
         # manifests need a caller-supplied deps outputHash/outputHashAlgo override.
         cuda.x86_64-linux = cudaHash;
