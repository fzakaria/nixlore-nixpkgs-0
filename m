From: "Kirk Matt" <kirkmatt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 09:42:52 +0000
Message-ID: <441723.patch.50ba678725f9@nixpkgs.nixlore.dev>
In-Reply-To: <441723@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723/commits/50ba678725f9a26b9ac8ec000f1db396a17886f4
X-GitHub-Login: Th0ught09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index cbde8d37acae..672ff6996f7c 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -367,15 +367,15 @@ in
     };
   };
 
-  gruvbox = mkTmuxPlugin {
+  gruvbox = mkTmuxPlugin rec {
     pluginName = "gruvbox";
     rtpFilePath = "gruvbox-tpm.tmux";
-    version = "unstable-2022-04-19";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "egel";
       repo = "tmux-gruvbox";
-      rev = "3f9e38d7243179730b419b5bfafb4e22b0a969ad";
-      hash = "sha256-jvGCrV94vJroembKZLmvGO8NknV1Hbgz2IuNmc/BE9A=";
+      tag = "v${version}";
+      hash = "sha256-TuWPw6sk61k7GnHwN2zH6x6mGurTHiA9f0E6NJfMa6g=";
     };
   };
 
