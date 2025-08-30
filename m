From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-beta: build in cuda release
Date: Sat, 30 Aug 2025 02:36:01 +0000
Message-ID: <438491.patch.1ec2dbd41d05@nixpkgs.nixlore.dev>
In-Reply-To: <438491@nixpkgs.nixlore.dev>
References: <438491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438491/commits/1ec2dbd41d05bccbde2e26447eba1c29f9a045ed
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index e87cd289e7a1..5dfc7ce01212 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -88,6 +88,8 @@ let
       ffmpeg-full = linux;
       firefox = linux;
       firefox-unwrapped = linux;
+      firefox-beta = linux;
+      firefox-beta-unwrapped = linux;
       gimp = linux;
       gimp3 = linux;
       gpu-screen-recorder = linux;
