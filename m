From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] telegram-desktop: add a note to remove lib{avif,heif,jxl} next release
Date: Tue, 12 Aug 2025 19:38:11 +0000
Message-ID: <433177.patch.eb36eb612502@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/eb36eb612502a1b189d2adeaffb8d3e32e67fbf4
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d4fc12f1e8995400fc073edd37bbc45942b76e0)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 4657879ab59e..a48e664894fe 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -103,6 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     # even though the last 3 dependencies are already in `kimageformats`,
     # because of a logic error in the cmake files, in td 5.15.{1,2} it
     # doesn't link when you don't add them explicitly
+    #
+    # this has been fixed
+    # (https://github.com/desktop-app/cmake_helpers/pull/413), remove next
+    # release
     kimageformats
     libavif
     libheif
