From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: add pname
Date: Mon, 02 Feb 2026 12:04:29 +0000
Message-ID: <486254.patch.99198086f822@nixpkgs.nixlore.dev>
In-Reply-To: <486254@nixpkgs.nixlore.dev>
References: <486254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486254/commits/99198086f822469f6565fefd6550de9ca29e0173
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tribler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index 73dacfd98fb8..ffb679a854ff 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -47,7 +47,7 @@ in
 
 python3.pkgs.buildPythonApplication {
   inherit version src;
-  name = "tribler";
+  pname = "tribler";
   pyproject = true;
 
   build-system = with python3.pkgs; [
