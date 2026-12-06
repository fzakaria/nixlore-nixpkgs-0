From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] t3code: add DuskyElf as maintainer
Date: Sun, 06 Dec 2026 04:59:42 +0000
Message-ID: <598204.patch.88edb15a388e@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204/commits/88edb15a388e87bc7fda88e549c4f730836ed2e3
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (opencode-go/muse-spark-1.3-contributor)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 31a63162d401..56896bdc7233 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -322,6 +322,7 @@ stdenv.mkDerivation (
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
         _0x4bs3nt
+        DuskyElf
         iamanaws
         qweered
       ];
