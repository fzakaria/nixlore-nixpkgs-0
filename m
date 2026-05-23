From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fence: migrate to __structuredAttrs
Date: Sat, 23 May 2026 15:45:01 +0000
Message-ID: <523396.patch.8b9910d5e363@nixpkgs.nixlore.dev>
In-Reply-To: <523396@nixpkgs.nixlore.dev>
References: <523396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523396/commits/8b9910d5e36325e4a7279a5049912382f74584f0
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fence/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
index afc276324a40..ecfaca88c76b 100644
--- a/pkgs/by-name/fe/fence/package.nix
+++ b/pkgs/by-name/fe/fence/package.nix
@@ -25,6 +25,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-sEGLnYC4gMo5jPCZxBXra3pmRigaq4bDcVFd52ru7rQ=";
 
+  __structuredAttrs = true;
+
   ldflags = [
     "-s"
     "-w"
