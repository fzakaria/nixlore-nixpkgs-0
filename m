From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fishPlugins.bobthefish: 0-unstable-2024-09-24 -> 0-unstable-2026-05-20
Date: Thu, 01 Oct 2026 14:26:43 +0000
Message-ID: <569045.patch.326fcf2eafaf@nixpkgs.nixlore.dev>
In-Reply-To: <569045@nixpkgs.nixlore.dev>
References: <569045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569045/commits/326fcf2eafaf4cee7520371c7ccdd65d0ac3d109
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/bobthefish.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
index ce433dd92618..8a8ab3b05243 100644
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -5,13 +5,13 @@
 }:
 buildFishPlugin {
   pname = "bobthefish";
-  version = "0-unstable-2024-09-24";
+  version = "0-unstable-2026-05-20";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
     repo = "theme-bobthefish";
-    rev = "e3b4d4eafc23516e35f162686f08a42edf844e40";
-    sha256 = "sha256-cXOYvdn74H4rkMWSC7G6bT4wa9d3/3vRnKed2ixRnuA=";
+    rev = "72a89d424644d087c182843a48fbf0a43c796f31";
+    sha256 = "sha256-wzC+PNpKCJy4zRAdY9wagrgUulAMb8B6lrwc106P7Zc=";
   };
 
   meta = {
