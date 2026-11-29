From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: channel block on the VZ Linux builder
Date: Sun, 29 Nov 2026 23:56:34 +0000
Message-ID: <595300.patch.83e54db0c841@nixpkgs.nixlore.dev>
In-Reply-To: <595300@nixpkgs.nixlore.dev>
References: <595300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595300/commits/83e54db0c8411a42f74d24d52c1bdb39ca78c2ca
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
