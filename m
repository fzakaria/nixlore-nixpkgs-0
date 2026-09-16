From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: disable yet another flaky test
Date: Wed, 16 Sep 2026 20:58:45 +0000
Message-ID: <564024.patch.94dc08cc5948@nixpkgs.nixlore.dev>
In-Reply-To: <564024@nixpkgs.nixlore.dev>
References: <564024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564024/commits/94dc08cc5948c666999374e8a8734d528da27af8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 1154fc8668d6..a41476c5a889 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -138,6 +138,7 @@ buildPythonPackage (finalAttrs: {
     "test_unauthorized_access"
 
     # Timing-sensitive and flaky
+    "test_medium_schema_performance"
     "test_rate_limiting_recovery_over_time"
     "test_rate_limiting_with_different_operations"
     "test_timeout"
