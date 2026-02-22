From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] keepass-keeagent: set pname and version
Date: Sun, 22 Feb 2026 13:46:06 +0000
Message-ID: <493032.patch.24cb1f5c610d@nixpkgs.nixlore.dev>
In-Reply-To: <493032@nixpkgs.nixlore.dev>
References: <493032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493032/commits/24cb1f5c610db0f8fe05edca04baff65cb3b0723
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass-keeagent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepass-keeagent/package.nix b/pkgs/by-name/ke/keepass-keeagent/package.nix
index a47eaf7b4281..15f03677a70a 100644
--- a/pkgs/by-name/ke/keepass-keeagent/package.nix
+++ b/pkgs/by-name/ke/keepass-keeagent/package.nix
@@ -36,7 +36,7 @@ let
 in
 # Mono is required to compile plugin at runtime, after loading.
 buildEnv {
-  name = drv.name;
+  inherit (drv) pname version;
   paths = [
     mono
     drv
