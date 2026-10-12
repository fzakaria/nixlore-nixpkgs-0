From: "Ron Lapushner" <12170856+Ronll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.prefix-highlight: unstable-2021-03-30 -> 0-unstable-2025-03-01
Date: Mon, 12 Oct 2026 21:55:44 +0000
Message-ID: <573399.patch.caff27df7bae@nixpkgs.nixlore.dev>
In-Reply-To: <573399@nixpkgs.nixlore.dev>
References: <573399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573399/commits/caff27df7bae0505797b2b2444d1f6fd778816b1
X-GitHub-Login: Ronll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picks up upstream fixes since 2021, including interpolation of all strings
(#38) and #{prefix_highlight} support in status-format[0]/[1] (#40).

Assisted-by: Grok Bot (xAI)
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index d4a079277292..7a02c1b2a65b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -749,12 +749,12 @@ in
 
   prefix-highlight = mkTmuxPlugin {
     pluginName = "prefix-highlight";
-    version = "unstable-2021-03-30";
+    version = "0-unstable-2025-03-01";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-prefix-highlight";
-      rev = "15acc6172300bc2eb13c81718dc53da6ae69de4f";
-      hash = "sha256-9LWRV0Hw8MmDwn5hWl3DrBuYUqBjLCO02K9bbx11MyM=";
+      rev = "06cbb4ecd3a0a918ce355c70dc56d79debd455c7";
+      hash = "sha256-wkMm2Myxau24E0fbXINPuL2dc8E4ZYe5Pa6A0fWhiw4=";
     };
     meta = {
       homepage = "https://github.com/tmux-plugins/tmux-prefix-highlight";
