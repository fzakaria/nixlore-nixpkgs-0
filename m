From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/77] osu-lazer-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:35 +0000
Message-ID: <541166.patch.32379a9bc7fb@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/32379a9bc7fb0c15d7ce5207912a6ef68ff947e0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer-bin/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh
index 19508b7825e9..7a1edd076fc5 100755
--- a/pkgs/by-name/os/osu-lazer-bin/update.sh
+++ b/pkgs/by-name/os/osu-lazer-bin/update.sh
@@ -15,7 +15,6 @@ echo "Updating osu-lazer-bin from $old_version to $new_version..."
 
 for pair in \
     'aarch64-darwin osu.app.Apple.Silicon.zip' \
-    'x86_64-darwin osu.app.Intel.zip' \
     'x86_64-linux osu.AppImage'
 do
     set -- $pair
