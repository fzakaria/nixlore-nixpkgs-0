From: "Nikita Rudenko" <nikita.rudenko@yadro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.kanagawa: 0-unstable-2025-02-10 -> 0-unstable-2025-12-17
Date: Thu, 25 Dec 2025 13:50:16 +0000
Message-ID: <474114.patch.1dbf6222ba85@nixpkgs.nixlore.dev>
In-Reply-To: <474114@nixpkgs.nixlore.dev>
References: <474114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474114/commits/1dbf6222ba8564b40086f5e3e966d585a7ac782b
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 9cddfe24341c..3a675436029a 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -423,12 +423,12 @@ in
 
   kanagawa = mkTmuxPlugin {
     pluginName = "kanagawa";
-    version = "0-unstable-2025-02-10";
+    version = "0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "Nybkox";
       repo = "tmux-kanagawa";
-      rev = "5440b9476627bf5f7f3526156a17ae0e3fd232dd";
-      hash = "sha256-sFL9/PMdPJxN7tgpc4YbUHW4PkCXlKmY7a7gi7PLcn8=";
+      rev = "10a59af0a50aacf7e68e6757fb42e94d1804246e";
+      hash = "sha256-ldc++p2PcYdzoOLrd4PGSrueAGNWncdbc5k6wmFM9kQ=";
     };
     meta = {
       homepage = "https://github.com/Nybkox/tmux-kanagawa";
