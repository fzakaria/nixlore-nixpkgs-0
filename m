From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] macvim: unpin Ruby and Perl
Date: Sun, 12 Oct 2025 16:10:28 +0000
Message-ID: <451385.patch.19815692fc83@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/19815692fc838a0110acb92a00a2e0f103b9e21b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/macvim.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 51dd36f47e96..fcb8a7de920e 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -7,9 +7,9 @@
   gettext,
   pkg-config,
   cscope,
-  ruby_3_2,
+  ruby,
   tcl,
-  perl540,
+  perl,
   luajit,
   darwin,
   libiconv,
@@ -18,9 +18,9 @@
 
 # Try to match MacVim's documented script interface compatibility
 let
-  perl = perl540;
-  # Ruby 3.2
-  ruby = ruby_3_2;
+  #perl = perl540;
+  # Ruby 3.3
+  #ruby = ruby_3_3;
 
   # Building requires a few system tools to be in PATH.
   # Some of these we could patch into the relevant source files (such as xcodebuild and
