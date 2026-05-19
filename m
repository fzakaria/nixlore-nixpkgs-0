From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osu-lazer: added philocalyst
Date: Tue, 19 May 2026 14:41:02 +0000
Message-ID: <521962.patch.27907800fefa@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962/commits/27907800fefac213ce5b2746a2628c54a1ffd06b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 44c44adaccf3..42a7e8fc9439 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -117,6 +117,7 @@ buildDotnetModule (finalAttrs: {
       gepbird
       thiagokokada
       Guanran928
+      philocalyst
     ];
     platforms = [
       "aarch64-linux"
