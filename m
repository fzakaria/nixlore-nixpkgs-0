From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] keepass-keetraytotp: set pname and version
Date: Sun, 22 Feb 2026 13:46:09 +0000
Message-ID: <493032.patch.4e42ac10287d@nixpkgs.nixlore.dev>
In-Reply-To: <493032@nixpkgs.nixlore.dev>
References: <493032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493032/commits/4e42ac10287d6b3009beb49871c7404148d1bd07
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass-keetraytotp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepass-keetraytotp/package.nix b/pkgs/by-name/ke/keepass-keetraytotp/package.nix
index 055756fdd001..e76cbd50f1e3 100644
--- a/pkgs/by-name/ke/keepass-keetraytotp/package.nix
+++ b/pkgs/by-name/ke/keepass-keetraytotp/package.nix
@@ -44,7 +44,7 @@ let
 in
 # Mono is required to compile plugin at runtime, after loading.
 buildEnv {
-  name = drv.name;
+  inherit (drv) pname version;
   paths = [
     mono
     drv
