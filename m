From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-{power,scheduler}: add riscv64-linux support
Date: Sun, 18 Oct 2026 22:07:23 +0000
Message-ID: <575765.patch.fe0a8405711f@nixpkgs.nixlore.dev>
In-Reply-To: <575765@nixpkgs.nixlore.dev>
References: <575765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575765/commits/fe0a8405711f6bc62219c0b6428ee54279729792
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-power/package.nix     | 1 +
 pkgs/by-name/sy/system76-scheduler/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/sy/system76-power/package.nix b/pkgs/by-name/sy/system76-power/package.nix
index c96b573cadb5..297803420539 100644
--- a/pkgs/by-name/sy/system76-power/package.nix
+++ b/pkgs/by-name/sy/system76-power/package.nix
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "i686-linux"
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [
       smonson
diff --git a/pkgs/by-name/sy/system76-scheduler/package.nix b/pkgs/by-name/sy/system76-scheduler/package.nix
index 791deab16cfd..0a980ec81953 100644
--- a/pkgs/by-name/sy/system76-scheduler/package.nix
+++ b/pkgs/by-name/sy/system76-scheduler/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage {
       "x86_64-linux"
       "x86-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = [ lib.maintainers.cmm ];
   };
