From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-npu-driver: remove superfluous git dependency
Date: Sun, 16 Aug 2026 19:00:13 +0000
Message-ID: <553404.patch.72e33823b4aa@nixpkgs.nixlore.dev>
In-Reply-To: <553404@nixpkgs.nixlore.dev>
References: <553404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553404/commits/72e33823b4aa7fad69ceb282d02f4c3aa035982a
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-npu-driver/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 4ea78a1b5775..86ffd91c198e 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -5,7 +5,6 @@
   openssl,
   boost,
   cmake,
-  git,
   level-zero,
   fetchFromGitHub,
 }:
