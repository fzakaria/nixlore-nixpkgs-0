From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.exercism-cli-fish-wrapper: 0-unstable-2026-09-29 -> 0-unstable-2026-11-26
Date: Sat, 10 Oct 2026 20:42:09 +0000
Message-ID: <572593.patch.708ec2cb76e0@nixpkgs.nixlore.dev>
In-Reply-To: <572593@nixpkgs.nixlore.dev>
References: <572593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572593/commits/708ec2cb76e0a0acc548dbf88532a313c0cd70b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
index 6437ab515eb9..2a4ebb3a0ceb 100644
--- a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
+++ b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
@@ -6,13 +6,13 @@
 }:
 buildFishPlugin {
   pname = "exercism-cli-fish-wrapper";
-  version = "0-unstable-2026-09-29";
+  version = "0-unstable-2026-11-26";
 
   src = fetchFromGitHub {
     owner = "glennj";
     repo = "exercism-cli-fish-wrapper";
-    rev = "36cf30be3fa00a69382d00af514ff3222626394f";
-    hash = "sha256-51mC2IOwSvH6QZpYNfpp2DofN69JRxDZjSXfzNM1Qm0=";
+    rev = "7710eb3f4cc5b9ec754a320c3d6216942e4214c1";
+    hash = "sha256-hWFjJ9kKPlhbtqtfdQzj+mf9YkiWOW+OktU3XiPVLQs=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
