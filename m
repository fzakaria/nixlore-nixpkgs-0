From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmfuse: unstable-2021-06-06 -> 0.2.3
Date: Sun, 24 Aug 2025 10:43:50 +0000
Message-ID: <436436.patch.25061288da92@nixpkgs.nixlore.dev>
In-Reply-To: <436436@nixpkgs.nixlore.dev>
References: <436436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436436/commits/25061288da92a85522676d9aa8a129c6f3ea5c72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmfuse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmfuse/package.nix b/pkgs/by-name/rm/rmfuse/package.nix
index 25de3b42ca68..830fff401bf6 100644
--- a/pkgs/by-name/rm/rmfuse/package.nix
+++ b/pkgs/by-name/rm/rmfuse/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "rmfuse";
-  version = "unstable-2021-06-06";
+  version = "0.2.3";
 
   pyproject = true;
 
