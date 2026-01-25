From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: leave comment why ffmpeg was pinned
Date: Sun, 25 Jan 2026 22:31:35 +0000
Message-ID: <483790.patch.89d1dbbed8f1@nixpkgs.nixlore.dev>
In-Reply-To: <483790@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790/commits/89d1dbbed8f10002c56c7bc99735c065e9cea49c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 013382e7f1f4..c5036dd29062 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -11,6 +11,8 @@
   writeText,
 
   ## various stuff that can be plugged in
+  # can't switch to ffmpeg_8 breaks firefox-esr-140
+  # see https://bugzilla.mozilla.org/show_bug.cgi?id=1962139
   ffmpeg_7,
   xorg,
   alsa-lib,
