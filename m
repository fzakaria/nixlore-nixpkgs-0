From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove pie from hardeningDisable
Date: Sun, 26 Oct 2025 22:35:28 +0000
Message-ID: <456020.patch.1d0624ac373c@nixpkgs.nixlore.dev>
In-Reply-To: <456020@nixpkgs.nixlore.dev>
References: <456020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456020/commits/1d0624ac373ccac132313addc5943d5ce3fc1ce3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index da50861fb459..1f18ade92c44 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -197,7 +197,6 @@ lib.makeOverridable (
       "fortify"
       "stackprotector"
       "pic"
-      "pie"
     ];
 
     ${if isModular then "outputs" else null} = [
