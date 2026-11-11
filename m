From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsharplint: 0.27.0 -> 0.27.2
Date: Wed, 11 Nov 2026 02:04:30 +0000
Message-ID: <586519.patch.36c18c7bd90f@nixpkgs.nixlore.dev>
In-Reply-To: <586519@nixpkgs.nixlore.dev>
References: <586519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586519/commits/36c18c7bd90fe2934fea7c7c59efa1434f4d2681
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsharplint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsharplint/package.nix b/pkgs/by-name/fs/fsharplint/package.nix
index 679d65435bb4..7f61c6150380 100644
--- a/pkgs/by-name/fs/fsharplint/package.nix
+++ b/pkgs/by-name/fs/fsharplint/package.nix
@@ -6,9 +6,9 @@
 buildDotnetGlobalTool {
   pname = "fsharplint";
   nugetName = "dotnet-fsharplint";
-  version = "0.27.0";
+  version = "0.27.2";
   executables = "dotnet-fsharplint";
-  nugetHash = "sha256-VXgCDoQad1p8K1zyw4ZynqwX8UB7F6NLXh13DafzYGw=";
+  nugetHash = "sha256-OVA/e/VD7pkWvHe0ZlBFD+xPw9AiZM0qf3TRWfrcRu4=";
   useDotnetFromEnv = true;
   strictDeps = true;
   __structuredAttrs = true;
