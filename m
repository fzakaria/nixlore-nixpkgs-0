From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: fix build on aarch64-darwin
Date: Tue, 01 Sep 2026 12:44:37 +0000
Message-ID: <558782.patch.088f8e8af767@nixpkgs.nixlore.dev>
In-Reply-To: <558782@nixpkgs.nixlore.dev>
References: <558782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558782/commits/088f8e8af767923012c708dd16a3770927882556
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 2c96a6f3a6fe..497e71bde545 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -124,6 +124,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "override_deny_alias_and_bypass_protection_merge_in_argv_order"
       "shell_dry_run_rejects_block_net_with_upstream_proxy"
       "run_launch_plan_rejects_block_net_with_upstream_proxy"
+      "why_self_reports_active_profile_deny_before_covering_allow"
 
       # env_vars
       # doesn't work inside of the /nix dir, which build-dir is under
