From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: channel block on the VZ Linux builder
Date: Mon, 30 Nov 2026 05:32:14 +0000
Message-ID: <595391.patch.93b6368c69fe@nixpkgs.nixlore.dev>
In-Reply-To: <595391@nixpkgs.nixlore.dev>
References: <595391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595391/commits/93b6368c69fe4b203d35ab94b1a676fcab259247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83e54db0c8411a42f74d24d52c1bdb39ca78c2ca)
---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index e76860cc3777..8cb14f58e08f 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -146,6 +146,7 @@ let
 
         # Depends on packages that need to be built on Linux
         (onSupportedDarwin "darwin.linux-builder")
+        (onSupportedDarwin "darwin.linux-builder-vz")
 
         # Basic Language support
         (onSupported "cargo")
