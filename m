From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-npu-driver: remove superfluous git dependency
Date: Mon, 17 Aug 2026 03:13:01 +0000
Message-ID: <553510.patch.85439152013e@nixpkgs.nixlore.dev>
In-Reply-To: <553510@nixpkgs.nixlore.dev>
References: <553510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553510/commits/85439152013e8733989efac1822438de1f162fcf
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-npu-driver/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 71b4b0c17b26..1ae4d6b2461d 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -5,7 +5,6 @@
   openssl,
   boost,
   cmake,
-  git,
   level-zero,
   pkg-config,
   fetchFromGitHub,
