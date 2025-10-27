From: "LPhinney1" <lphinne1@uncc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.rose-pine: unstable-2024-01-08 -> 0-unstable-2025-08-26
Date: Mon, 27 Oct 2025 18:38:53 +0000
Message-ID: <456270.patch.2d53c759a6d8@nixpkgs.nixlore.dev>
In-Reply-To: <456270@nixpkgs.nixlore.dev>
References: <456270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456270/commits/2d53c759a6d8d5700d50ad93468fa2237274f601
X-GitHub-Login: loganphinney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index ce5dd347c49c..4b8464273510 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -708,13 +708,13 @@ in
 
   rose-pine = mkTmuxPlugin {
     pluginName = "rose-pine";
-    version = "unstable-2024-01-08";
+    version = "0-unstable-2025-08-26";
     rtpFilePath = "rose-pine.tmux";
     src = fetchFromGitHub {
       owner = "rose-pine";
       repo = "tmux";
-      rev = "dd6d01338ac4afeb96542dcf24e4a7fe179b69e6";
-      hash = "sha256-Tccb4VjdotOSw7flJV4N0H4557NxRhXiCecZBPU9ICQ=";
+      rev = "009800e5c892c0e75de648881f8ba09a90c145b0";
+      hash = "sha256-OJMBCZwqrEu2DTlojqQ3pIp2sfjIzT9ORw0ajVgZ8vo=";
     };
     meta = {
       homepage = "https://github.com/rose-pine/tmux";
