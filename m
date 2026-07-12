From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/77] tailwindcss_3: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:08 +0000
Message-ID: <541166.patch.1c709898af9c@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/1c709898af9c5ce40ccafd1986489a03187f4c0a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_3/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailwindcss_3/update.sh b/pkgs/by-name/ta/tailwindcss_3/update.sh
index 0bc2cd7d0117..7ce464ea7f2d 100755
--- a/pkgs/by-name/ta/tailwindcss_3/update.sh
+++ b/pkgs/by-name/ta/tailwindcss_3/update.sh
@@ -27,5 +27,4 @@ function updatePlatform() {
 updatePlatform aarch64-darwin macos-arm64
 updatePlatform aarch64-linux linux-arm64
 updatePlatform armv7l-linux linux-armv7
-updatePlatform x86_64-darwin macos-x64
 updatePlatform x86_64-linux linux-x64
